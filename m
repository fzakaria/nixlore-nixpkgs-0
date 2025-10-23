From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: 1.20.4 -> 1.21.0
Date: Thu, 23 Oct 2025 02:51:31 +0000
Message-ID: <454753.patch.4a07a7e72ccb@nixpkgs.nixlore.dev>
In-Reply-To: <454753@nixpkgs.nixlore.dev>
References: <454753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454753/commits/4a07a7e72ccbf8f5ee3cbafa0fcd87c71a12431b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 020054b5b8b8..03d849dfd6c7 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.20.4";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    hash = "sha256-GZ+/NzOjcKTYOq4HajKGD68RNxIdXxfLo/pAewaZ8F8=";
+    hash = "sha256-U6JRwpIy/cdz+/Cye7QqipouokD/geBfsN23Z2FOQ0Y=";
   };
 
-  vendorHash = "sha256-mhT5s1nIdX/57TDEaWwbni0E7DX0W0WwwvrSr7L66hI=";
+  vendorHash = "sha256-5mYEgGlLrj47osCpkpHnDmpD/t7lCjfykRA4ufDGEgE=";
 
   proxyVendor = true;
 
