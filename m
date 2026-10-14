From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlist: 1.4.0 -> 1.5.0
Date: Wed, 14 Oct 2026 06:43:44 +0000
Message-ID: <573915.patch.8f7f98a7b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <573915@nixpkgs.nixlore.dev>
References: <573915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573915/commits/8f7f98a7b8c2acd38c527e46c3f52120316fdf56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlist/package.nix b/pkgs/by-name/cl/cloudlist/package.nix
index e555e9a40566..b8e5721b13ca 100644
--- a/pkgs/by-name/cl/cloudlist/package.nix
+++ b/pkgs/by-name/cl/cloudlist/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cloudlist";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "cloudlist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SxrCkaHhlf/+rYcYjuE7UecQWoAhgVy+keRbc0py36k=";
+    hash = "sha256-5hmiLbgVCQblIz+F2hfqNqfh/6n1HBolXPaceRtV1xY=";
   };
 
-  vendorHash = "sha256-V+2ByID1/2yaxuy7OL21ZBzYgZchszMOblL0bNglcEY=";
+  vendorHash = "sha256-ZdVSc4o7PUFUoeczs/MfXfJZAwqG9s7gk7AvsAI8N7I=";
 
   subPackages = [ "cmd/cloudlist/" ];
 
