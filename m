From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docs/build-helpers/appimage: support fnOrAttrs argument for wrapType2
Date: Wed, 13 May 2026 09:27:13 +0000
Message-ID: <519730.patch.ba8db8fba690@nixpkgs.nixlore.dev>
In-Reply-To: <519730@nixpkgs.nixlore.dev>
References: <519730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519730/commits/ba8db8fba6902b1fb9cc32b44ff274c7d1a0702d
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/appimagetools.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
index 2a9ac9a2b7b7..bd6039ffe1f1 100644
--- a/doc/build-helpers/images/appimagetools.section.md
+++ b/doc/build-helpers/images/appimagetools.section.md
@@ -12,7 +12,7 @@ The `appimageTools` API is unstable and may be subject to backwards-incompatible
 
 Use `wrapType2` to wrap any AppImage.
 This will create a FHS environment with many packages [expected to exist](https://github.com/AppImage/pkg2appimage/blob/master/excludelist) for the AppImage to work.
-`wrapType2` expects an argument with the `src` attribute, and either a `name` attribute or `pname` and `version` attributes.
+`wrapType2` expects a function or an attrset with the `src` attribute, and either a `name` attribute or `pname` and `version` attributes.
 
 It will eventually call into [`buildFHSEnv`](#sec-fhs-environments), and any extra attributes in the argument to `wrapType2` will be passed through to it.
 This means that you can pass the `extraInstallCommands` attribute, for example, and it will have the same effect as described in [`buildFHSEnv`](#sec-fhs-environments).
