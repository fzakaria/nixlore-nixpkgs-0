From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcsv: 9.07 -> 9.09
Date: Sat, 21 Nov 2026 08:43:55 +0000
Message-ID: <591209.patch.451902e5a777@nixpkgs.nixlore.dev>
In-Reply-To: <591209@nixpkgs.nixlore.dev>
References: <591209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591209/commits/451902e5a7772f5795b9efd835e423227052bd59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidcsv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidcsv/package.nix b/pkgs/by-name/ra/rapidcsv/package.nix
index e81e77b8b0df..7782554759e4 100644
--- a/pkgs/by-name/ra/rapidcsv/package.nix
+++ b/pkgs/by-name/ra/rapidcsv/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidcsv";
-  version = "9.07";
+  version = "9.09";
 
   src = fetchFromGitHub {
     owner = "d99kris";
     repo = "rapidcsv";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pU9vQAqftIV54+5aUxedomw+g8tUV1iGeHsLL70OuuI=";
+    hash = "sha256-gQ9j/BC88QYhSS1njgkb1+BH6kmDowUUi9+2OaT3/3Q=";
   };
 
   nativeBuildInputs = [
