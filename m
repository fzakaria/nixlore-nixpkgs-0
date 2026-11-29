From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bentopdf: 2.8.11 -> 2.8.12
Date: Sun, 29 Nov 2026 15:41:27 +0000
Message-ID: <595087.patch.dc3149dd0cfc@nixpkgs.nixlore.dev>
In-Reply-To: <595087@nixpkgs.nixlore.dev>
References: <595087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595087/commits/dc3149dd0cfc8c1029ad92617791935bc2667064
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index 1eef3dba3acf..5a46bea1dd74 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -8,15 +8,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bentopdf";
-  version = "2.8.11";
+  version = "2.8.12";
 
   src = fetchFromGitHub {
     owner = "alam00000";
     repo = "bentopdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZhG2nkRJt5qMEHhYRyh5wmqS5oKn4f1HX/3Bt6xyJy8=";
+    hash = "sha256-jHn0m7UByu1OUCJfAhD8oFPEviR/Cfl8ZX/uX1AwIs4=";
   };
-  npmDepsHash = "sha256-tN6ky6c1WXKXEgb9Gx1mB+9UpjEPlBXcvqXdDgXOkG4=";
+  npmDepsHash = "sha256-0CL7Na5aauNbBmqHbwzp4cQw7ZQ4/AoUn5+htylJ8pM=";
   npmDepsFetcherVersion = 2;
 
   npmBuildFlags = [
