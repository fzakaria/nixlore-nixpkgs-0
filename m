From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/87] aver: 0.36.0 -> 0.38.0
Date: Tue, 01 Dec 2026 15:28:35 +0000
Message-ID: <596149.patch.9d8fec9f77de@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9d8fec9f77de521b236111b67476a65066d1dfd1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index 94f4d7f62905..a4ac61b0a7d2 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.36.0";
+  version = "0.38.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OwuKW97Q/+QIBZK52p/7UXDUCGvsNfOyBl04E3aclG4=";
+    hash = "sha256-nXT6HcEZLU1li42xkeygw1yc/sbwzxFTD4X817DXDSE=";
   };
 
-  cargoHash = "sha256-hFDlod4ZPhGD97hWLEFQyTHSm3P2wjaJ3vmDd23/QaY=";
+  cargoHash = "sha256-7lJr4+KMq3Fx5MBorgbWHeFYxPcd4oX3/Qi69mhWAnE=";
 
   cargoBuildFlags = [
     "--workspace"
