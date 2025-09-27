From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openseachest: 24.08.1 -> 25.05
Date: Sat, 27 Sep 2025 03:50:05 +0000
Message-ID: <446529.patch.53df3fd92cbd@nixpkgs.nixlore.dev>
In-Reply-To: <446529@nixpkgs.nixlore.dev>
References: <446529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446529/commits/53df3fd92cbd559bc7810914cac7f60f0325a0d8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f401bb0c8aa64aee8f8713b69968790373d83387)
---
 pkgs/by-name/op/openseachest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openseachest/package.nix b/pkgs/by-name/op/openseachest/package.nix
index 94b42f0f2bfe..bff6d89ec4f1 100644
--- a/pkgs/by-name/op/openseachest/package.nix
+++ b/pkgs/by-name/op/openseachest/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openseachest";
-  version = "24.08.1";
+  version = "25.05";
 
   src = fetchFromGitHub {
     owner = "Seagate";
     repo = "openSeaChest";
     rev = "v${version}";
-    hash = "sha256-1vfWX6uTQcM6K6wu9Ygu2xZV4nXm6VnwNHmQ2ceh62s=";
+    hash = "sha256-rxy+A2HV20RbCF6rnl04RwAP7LHm1jM9Y78N08pBr6E=";
     fetchSubmodules = true;
   };
 
