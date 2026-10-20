From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.13.0 -> 0.15.1
Date: Tue, 20 Oct 2026 01:01:19 +0000
Message-ID: <576181.patch.335dc4e988d5@nixpkgs.nixlore.dev>
In-Reply-To: <576181@nixpkgs.nixlore.dev>
References: <576181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576181/commits/335dc4e988d54895c068d6789e00592f0b8ee598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index 55667e6897bd..f353043914ed 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.13.0";
+  version = "0.15.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QajWO0R6mLJ/3svhc30Gbwr+wlDATExL2Raio+WHZks=";
+    hash = "sha256-n0MMGJ+l3xCECJIxBWmGdrlK/3oCJ7LTcSoCJEGRMXs=";
   };
 
-  vendorHash = "sha256-Ta/HF6EUQRH5I2Ggli2WsBgGm1sil5CImeLuvgmCVbg=";
+  vendorHash = "sha256-7QW8BQ+5Vj6eGECLxbaiZ2CEgHYIbi55g+Rzmf/txcw=";
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database
