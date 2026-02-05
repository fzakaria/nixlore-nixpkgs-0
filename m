From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] mongodb-atlas-cli: 1.60.1 -> 1.60.2
Date: Thu, 05 Feb 2026 16:52:24 +0000
Message-ID: <487343.patch.abef8536d843@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/abef8536d843b7f7be35c7c342cd8c6d663b8f9e
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-atlas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
index 6a92aab89813..69ae9bcf39ec 100644
--- a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
@@ -13,16 +13,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "mongodb-atlas-cli";
-  version = "1.60.1";
+  version = "1.60.2";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-atlas-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lZxZODgkjcPrtI0HnO5JDsVPDqSPIsi4oqWXO6jbvyM=";
+    hash = "sha256-XSlte4BeFcuCmoxPCldLpBXd2x9Kc6wreVOqFqD9oZA=";
   };
 
-  vendorHash = "sha256-Z52ECOdbTmnyvahaAPJundd2eJy6hIfWxaTgfIl9tMc=";
+  vendorHash = "sha256-bmqgQJchFtB6fuGE4qxaNlvVMCxlDWLg4WtCCaUL68A=";
 
   nativeBuildInputs = [ installShellFiles ];
 
