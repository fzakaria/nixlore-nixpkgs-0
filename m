From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chcase: 2.4.0 -> 3.0.0
Date: Sat, 03 Oct 2026 06:41:31 +0000
Message-ID: <569684.patch.7b41557a67cd@nixpkgs.nixlore.dev>
In-Reply-To: <569684@nixpkgs.nixlore.dev>
References: <569684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569684/commits/7b41557a67cd5cd8eaafbaa4fd89355a6c50c0d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chcase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chcase/package.nix b/pkgs/by-name/ch/chcase/package.nix
index 419062827102..71b66dd847ff 100644
--- a/pkgs/by-name/ch/chcase/package.nix
+++ b/pkgs/by-name/ch/chcase/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chcase";
-  version = "2.4.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "chcase";
     tag = finalAttrs.version;
-    hash = "sha256-nvvfmw4tM3LuBAg503wu+EPg6iOLgd5XJ/ncdonbGnA=";
+    hash = "sha256-+aTBrsmoGw8ezYZbvYQblkiwExOKKWBi25zKEmhAAsU=";
   };
 
   nativeBuildInputs = [
