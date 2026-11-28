From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.18.0 -> 1.19.0
Date: Sat, 28 Nov 2026 20:35:25 +0000
Message-ID: <594704.patch.ec37553f8ad5@nixpkgs.nixlore.dev>
In-Reply-To: <594704@nixpkgs.nixlore.dev>
References: <594704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594704/commits/ec37553f8ad5e4ad8bda1cb95ef242dcb8081c88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niks3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 58b97f467a23..937196a1ca7e 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.18.0";
+  version = "1.19.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QVyM2INwcmj9pEenKVBFGs19n34hKzfw+A6QeFaHPNk=";
+    hash = "sha256-shQ1apGK+oPUvQhTaMXkTlSKyFWSy34iyisqTqQPvaQ=";
   };
 
-  vendorHash = "sha256-rwmSuiEkrLe7N81FdVQkq70tZWlR9bETdT8s5Qw9Mhc=";
+  vendorHash = "sha256-9o8GjSe18J5kMXMin4Nb5TfdGlzVptp0PNoWbMdVowg=";
 
   subPackages = [
     "cmd/niks3"
