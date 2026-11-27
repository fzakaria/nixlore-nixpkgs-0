From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: 1.16.2 -> 1.16.3
Date: Fri, 27 Nov 2026 07:41:36 +0000
Message-ID: <594002.patch.a5e8c4621f25@nixpkgs.nixlore.dev>
In-Reply-To: <594002@nixpkgs.nixlore.dev>
References: <594002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594002/commits/a5e8c4621f2532d30e233635f08db377df51e662
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/packer/package.nix b/pkgs/by-name/pa/packer/package.nix
index 966fe666d893..333a250189f2 100644
--- a/pkgs/by-name/pa/packer/package.nix
+++ b/pkgs/by-name/pa/packer/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "packer";
-  version = "1.16.2";
+  version = "1.16.3";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QHpOkhPnR9K3Nd5J2tcrwDRpl1udiaHgvHSFard+uK0=";
+    hash = "sha256-Bv3qQxTIdyqSai/xUEXVKLJWVdqbLAtLkGl+ovy09js=";
   };
 
-  vendorHash = "sha256-s0KvpPgkActwu7UFhfzZ5a8Qv8b+sNVScLLCwCxzrE8=";
+  vendorHash = "sha256-DAhfRUHED5pb+g/MCv/J37xWhnmiQVR1PwoxH/EE1k0=";
 
   subPackages = [ "." ];
 
