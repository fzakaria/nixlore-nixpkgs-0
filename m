From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlist: 1.5.0 -> 1.5.1
Date: Tue, 27 Oct 2026 13:21:12 +0000
Message-ID: <579652.patch.c7bf3d1a46f5@nixpkgs.nixlore.dev>
In-Reply-To: <579652@nixpkgs.nixlore.dev>
References: <579652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579652/commits/c7bf3d1a46f5228e4e9b1e96f36cccd029165414
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlist/package.nix b/pkgs/by-name/cl/cloudlist/package.nix
index b8e5721b13ca..6a0e355e39bc 100644
--- a/pkgs/by-name/cl/cloudlist/package.nix
+++ b/pkgs/by-name/cl/cloudlist/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cloudlist";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "cloudlist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5hmiLbgVCQblIz+F2hfqNqfh/6n1HBolXPaceRtV1xY=";
+    hash = "sha256-eNq7qKdGEhOdGdwMUtj8XtNsXdFne0VBeVEXkG+A10Q=";
   };
 
-  vendorHash = "sha256-ZdVSc4o7PUFUoeczs/MfXfJZAwqG9s7gk7AvsAI8N7I=";
+  vendorHash = "sha256-lo+5PKLeBwcQQBmSXOXhey96htM3OiLpk4Lyoi6j+/0=";
 
   subPackages = [ "cmd/cloudlist/" ];
 
