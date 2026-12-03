From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] september: 0.5.5 -> 0.6.1
Date: Thu, 03 Dec 2026 09:07:40 +0000
Message-ID: <597002.patch.fa7d96ee0d16@nixpkgs.nixlore.dev>
In-Reply-To: <597002@nixpkgs.nixlore.dev>
References: <597002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597002/commits/fa7d96ee0d16e9efeaacd88b7ab46d0d897448be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/september/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/september/package.nix b/pkgs/by-name/se/september/package.nix
index 18362a26986b..3fdfc0c2b9e6 100644
--- a/pkgs/by-name/se/september/package.nix
+++ b/pkgs/by-name/se/september/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "september";
-  version = "0.5.5";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gemrest";
     repo = "september";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c0o0jH2ZkdJzzc/ZbnVhvA7wBAB0GEjwf1qBYa9mbbg=";
+    hash = "sha256-oPkcZqGgCQJXva+yRFB7W+vmTkU+AS8xaxIqaV9aKrM=";
   };
 
-  cargoHash = "sha256-+h+CV1L6lvca9ryFUNtxZ5nswGmxx4Rcv/2qp32IZok=";
+  cargoHash = "sha256-yNdQxaV/7W2dm04ERWp3f7SEU5TSn5FLvibMD27OUqc=";
 
   nativeBuildInputs = [
     pkg-config
