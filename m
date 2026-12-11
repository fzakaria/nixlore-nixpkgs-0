From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aver: 0.38.0 -> 0.39.0
Date: Fri, 11 Dec 2026 08:27:41 +0000
Message-ID: <600676.patch.62c24be08874@nixpkgs.nixlore.dev>
In-Reply-To: <600676@nixpkgs.nixlore.dev>
References: <600676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600676/commits/62c24be088744eb391a14bcf1a8fa11f4c02fb71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index a4ac61b0a7d2..58b3bfe3c9bc 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.38.0";
+  version = "0.39.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nXT6HcEZLU1li42xkeygw1yc/sbwzxFTD4X817DXDSE=";
+    hash = "sha256-kd6O1xqoSAQgHEp+lg+kM9Xb6gKQMBOMdLmvbqjoNRw=";
   };
 
-  cargoHash = "sha256-7lJr4+KMq3Fx5MBorgbWHeFYxPcd4oX3/Qi69mhWAnE=";
+  cargoHash = "sha256-emzpoM67FUzpJkbVQJmmM+wLAO2nVVwfAu5n7f0BoiI=";
 
   cargoBuildFlags = [
     "--workspace"
