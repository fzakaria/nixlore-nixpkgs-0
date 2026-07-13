From: "hansdeutsch" <ingenieux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in platform notes regarding target platform
Date: Mon, 13 Jul 2026 18:11:57 +0000
Message-ID: <541555.patch.ede9624acc30@nixpkgs.nixlore.dev>
In-Reply-To: <541555@nixpkgs.nixlore.dev>
References: <541555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541555/commits/ede9624acc305150e9aba94e0a1d153e647b6eb6
X-GitHub-Login: hansdeutsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/platform-notes.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 2aeee55ba2cd..8feabe4375ce 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -314,7 +314,7 @@ The different target SDK and hooks are mangled based on role:
 
 - `DEVELOPER_DIR_FOR_BUILD` and `MACOSX_DEPLOYMENT_TARGET_FOR_BUILD` for the build platform;
 - `DEVELOPER_DIR` and `MACOSX_DEPLOYMENT_TARGET` for the host platform; and
-- `DEVELOPER_DIR_FOR_TARGET` and `MACOSX_DEPLOYMENT_TARGET_FOR_TARGET` for the build platform.
+- `DEVELOPER_DIR_FOR_TARGET` and `MACOSX_DEPLOYMENT_TARGET_FOR_TARGET` for the target platform.
 
 In static compilation situations, it is possible for the build and host platform to be the same platform but have different SDKs with the same version (one dynamic and one static).
 cc-wrapper and bintools-wrapper take care of handling this distinction.
