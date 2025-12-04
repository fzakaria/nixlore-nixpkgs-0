From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyang: 3.13.6 -> 6.4.13
Date: Thu, 04 Dec 2025 05:09:01 +0000
Message-ID: <467730.patch.b2949924cbd2@nixpkgs.nixlore.dev>
In-Reply-To: <467730@nixpkgs.nixlore.dev>
References: <467730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467730/commits/b2949924cbd25c7edcff4c93b7d29eda501c1afa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyang/package.nix b/pkgs/by-name/li/libyang/package.nix
index 1838497f1208..225d4a9ff0dc 100644
--- a/pkgs/by-name/li/libyang/package.nix
+++ b/pkgs/by-name/li/libyang/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libyang";
-  version = "3.13.6";
+  version = "6.4.13";
 
   src = fetchFromGitHub {
     owner = "CESNET";
     repo = "libyang";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rc/WdBCVZDwensqnVMrQXCPevLg0INidzN9Qwhqw2Mk=";
+    hash = "sha256-kykfPU7tGkPY2nYKGDDiOwKpheNvsnDST9bX7nCpKzM=";
   };
 
   outputs = [
