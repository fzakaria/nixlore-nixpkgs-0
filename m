From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discount: 3.0.1.3 -> 3.0.2.0
Date: Sat, 29 Aug 2026 13:24:45 +0000
Message-ID: <557694.patch.86f53931a0c1@nixpkgs.nixlore.dev>
In-Reply-To: <557694@nixpkgs.nixlore.dev>
References: <557694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557694/commits/86f53931a0c16da7695e03a2455b70c59128db23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/discount/package.nix b/pkgs/by-name/di/discount/package.nix
index 9816bffee910..24731faab770 100644
--- a/pkgs/by-name/di/discount/package.nix
+++ b/pkgs/by-name/di/discount/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.0.1.3";
+  version = "3.0.2.0";
   pname = "discount";
 
   src = fetchFromGitHub {
     owner = "Orc";
     repo = "discount";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-b3cC/dWfhkuYSPGmuJIiAcvEdN5KAMjPYeit1lr546o=";
+    hash = "sha256-VApMh5Q+4ZKVIhXbXwqcm6TIP3kcZHs5vZojpSP1F+8=";
   };
 
   patches = [ ./fix-configure-path.patch ];
