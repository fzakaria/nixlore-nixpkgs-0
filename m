From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runme: 3.17.3 -> 3.17.4
Date: Wed, 19 Aug 2026 19:27:34 +0000
Message-ID: <554428.patch.89d32275078c@nixpkgs.nixlore.dev>
In-Reply-To: <554428@nixpkgs.nixlore.dev>
References: <554428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554428/commits/89d32275078c2f197d8e039f02e5177bc2e1541b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
index 5bbc785066a6..c93b901e3525 100644
--- a/pkgs/by-name/ru/runme/package.nix
+++ b/pkgs/by-name/ru/runme/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "runme";
-  version = "3.17.3";
+  version = "3.17.4";
 
   src = fetchFromGitHub {
     owner = "runmedev";
     repo = "runme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FhhRX8UOKxhf7xcYtkHNwv8Wi6/548ih+ZrXlVCxs0I=";
+    hash = "sha256-Pj9VYmea6MApzncRgyvQQopEWnYZruSBehAJc+xyxeM=";
   };
 
-  vendorHash = "sha256-v4t+m+uAj/Lv5kWSGEqJIAVMoDR4hqIKMuqFIlVH3fg=";
+  vendorHash = "sha256-46RVgprlZd5UwpqLCIEWjR9rLzVBL+HnkhQDPL3Tguw=";
 
   nativeBuildInputs = [
     installShellFiles
