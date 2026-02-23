From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nb: 7.24.1 -> 7.25.0
Date: Mon, 23 Feb 2026 21:50:45 +0000
Message-ID: <493456.patch.b51d077e0b4b@nixpkgs.nixlore.dev>
In-Reply-To: <493456@nixpkgs.nixlore.dev>
References: <493456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493456/commits/b51d077e0b4bc4476b43615e832e1dd8074ace13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
index 8cbb3cc0f5f5..7729074ddf02 100644
--- a/pkgs/by-name/nb/nb/package.nix
+++ b/pkgs/by-name/nb/nb/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nb";
-  version = "7.24.1";
+  version = "7.25.0";
 
   src = fetchFromGitHub {
     owner = "xwmx";
     repo = "nb";
     rev = finalAttrs.version;
-    hash = "sha256-NTBRuxy66mytpJ/UNeS1N2jIMu4IrZmGNp/jPwa2qZI=";
+    hash = "sha256-+QRKv+zKOz8qDD1Ecpavl0ybf4nIcy0flNLHhyR+fxA=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
