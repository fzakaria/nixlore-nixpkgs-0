From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envconsul: 0.14.0 -> 0.14.1
Date: Fri, 23 Oct 2026 15:28:57 +0000
Message-ID: <577919.patch.08fb8d1b66c3@nixpkgs.nixlore.dev>
In-Reply-To: <577919@nixpkgs.nixlore.dev>
References: <577919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577919/commits/08fb8d1b66c305aff81922ae6a5ff6aee5df2e8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envconsul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envconsul/package.nix b/pkgs/by-name/en/envconsul/package.nix
index c27d8c745e84..53bcc75f2050 100644
--- a/pkgs/by-name/en/envconsul/package.nix
+++ b/pkgs/by-name/en/envconsul/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "envconsul";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "envconsul";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-F04Cq9iOGP+z6x59pkRye1Fx8ZAgsSnbr7tGsNK2LxM=";
+    hash = "sha256-YJnvDNOMRlE7REDYU6NWf8/ol46ch4Tkn8AoTZPWspM=";
   };
 
-  vendorHash = "sha256-poRw02L/py6H8Dtd4gAqJ70lFJOYjzYU7lRkpHS8u8A=";
+  vendorHash = "sha256-njM8ENkXNfXApHnzWXPZZp8OFP/Fm6DDMZxoAN1zpBc=";
 
   ldflags = [
     "-s"
