From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: 1.16.1 -> 1.16.2
Date: Tue, 03 Nov 2026 20:57:50 +0000
Message-ID: <582826.patch.1d99bb7a8e4e@nixpkgs.nixlore.dev>
In-Reply-To: <582826@nixpkgs.nixlore.dev>
References: <582826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582826/commits/1d99bb7a8e4ecc1156e448ddc4205c7310f9ad21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/packer/package.nix b/pkgs/by-name/pa/packer/package.nix
index 5425a184d402..966fe666d893 100644
--- a/pkgs/by-name/pa/packer/package.nix
+++ b/pkgs/by-name/pa/packer/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "packer";
-  version = "1.16.1";
+  version = "1.16.2";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2XtuVP4CDJjpylLsSClukDdSaosn45hw46SceqoNESg=";
+    hash = "sha256-QHpOkhPnR9K3Nd5J2tcrwDRpl1udiaHgvHSFard+uK0=";
   };
 
-  vendorHash = "sha256-S42vmdO5rHz+DNxp6cXE/vJ4FMNx5lnCV2tnn4agkrk=";
+  vendorHash = "sha256-s0KvpPgkActwu7UFhfzZ5a8Qv8b+sNVScLLCwCxzrE8=";
 
   subPackages = [ "." ];
 
