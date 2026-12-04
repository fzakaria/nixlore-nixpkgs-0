From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] snd: enable strictDeps, structuredAttrs
Date: Fri, 04 Dec 2026 20:27:11 +0000
Message-ID: <597635.patch.7c872fcf24f0@nixpkgs.nixlore.dev>
In-Reply-To: <597635@nixpkgs.nixlore.dev>
References: <597635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597635/commits/7c872fcf24f0a06464c7575b8b0a27efb48db17e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 7c570e94b9da..053c3e55a2e6 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "snd";
   version = "26.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/snd/snd-${finalAttrs.version}.tar.gz";
     hash = "sha256-KTc3QGcrWWNlKmy4HSfiWq6wiu082xpyABITPeu3iEc=";
