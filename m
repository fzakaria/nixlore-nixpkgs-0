From: "Anthony Rabbito" <arabbito@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: bump kubebuilder
Date: Wed, 23 Jul 2025 02:50:29 +0000
Message-ID: <427630.patch.ca8fa4c21b18@nixpkgs.nixlore.dev>
In-Reply-To: <427630@nixpkgs.nixlore.dev>
References: <427630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427630/commits/ca8fa4c21b1817a95de6c004c2167809fb104d8b
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <arabbito@coreweave.com>
---
 pkgs/by-name/ku/kubebuilder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 7b6f16099c62..828215f5fb0e 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "kubebuilder";
-  version = "4.7.0";
+  version = "4.7.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     rev = "v${version}";
-    hash = "sha256-ZkBWpYtTfv4bzyqgqHNBLjpK06qzyrgHU3ty+z1efs4=";
+    hash = "sha256-nyjwLP1qy6X7BFtagXoqFawqRoDbKq6YSY7/XjsgC7M=";
   };
 
   vendorHash = "sha256-YtvIx0+kKEjC3hsHvXbZZhNqJD2gmjaS3tWtEWaU7SQ=";
