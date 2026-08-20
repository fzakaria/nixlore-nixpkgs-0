From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fizz: 2026.07.27.00 -> 2026.11.23.00
Date: Thu, 20 Aug 2026 19:47:22 +0000
Message-ID: <554799.patch.44072b0c1be0@nixpkgs.nixlore.dev>
In-Reply-To: <554799@nixpkgs.nixlore.dev>
References: <554799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554799/commits/44072b0c1be0ee28e8804b3dd3ce328f93be0808
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index cdd5366909aa..3c79f8590557 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2026.07.27.00";
+  version = "2026.11.23.00";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zOTBC6G7mIVN/s56aUXEqs2FG2z/33jG/W5GUq4GwO0=";
+    hash = "sha256-zajOzPFpD+w5WLklf3NKxNf0kVwp1cmTcwdHwStU1kI=";
   };
 
   nativeBuildInputs = [
