From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartube-yt-dlp: 2.5.231 -> 2.5.253
Date: Sun, 08 Nov 2026 13:27:23 +0000
Message-ID: <584945.patch.e508e2e06ffc@nixpkgs.nixlore.dev>
In-Reply-To: <584945@nixpkgs.nixlore.dev>
References: <584945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584945/commits/e508e2e06ffc91d5f10bd213790472ca82ce70af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
index 1a46c00ca02a..39de12b6409b 100644
--- a/pkgs/by-name/ta/tartube/package.nix
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tartube";
-  version = "2.5.231";
+  version = "2.5.253";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "axcore";
     repo = "tartube";
     tag = "v${version}";
-    sha256 = "sha256-eeVzDvQn4uBD1lceEHq1fTEDS8cVi92z/ECY8OG4SbI=";
+    sha256 = "sha256-NKZJJPva2BKiTIQp15kyeDhTdGzWPCCiJJty3BzWT6E=";
   };
 
   nativeBuildInputs = [
