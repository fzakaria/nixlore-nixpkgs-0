From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantomsocks: 0-unstable-2023-11-30 -> 0-unstable-2025-08-07
Date: Wed, 27 Aug 2025 21:15:50 +0000
Message-ID: <437675.patch.faf7899f2937@nixpkgs.nixlore.dev>
In-Reply-To: <437675@nixpkgs.nixlore.dev>
References: <437675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437675/commits/faf7899f2937e36b7f7da51483beab07d47069a6
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phantomsocks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phantomsocks/package.nix b/pkgs/by-name/ph/phantomsocks/package.nix
index 7af6bab5f3b8..c19482e55cf9 100644
--- a/pkgs/by-name/ph/phantomsocks/package.nix
+++ b/pkgs/by-name/ph/phantomsocks/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule {
   pname = "phantomsocks";
-  version = "0-unstable-2023-11-30";
+  version = "0-unstable-2025-08-07";
 
   src = fetchFromGitHub {
     owner = "macronut";
     repo = "phantomsocks";
-    rev = "b1b13c5b88cf3bac54f39c37c0ffcb0b46e31049";
-    hash = "sha256-ptCzd2/8dNHjAkhwA2xpZH8Ki/9DnblHI2gAIpgM+8E=";
+    rev = "c52f1bde25ed5df07eb4cd010a3d508c5cf023e0";
+    hash = "sha256-V9XBCHih409IqKx3TM37fvxYzP0bv46M0DgKgj64RFg=";
   };
 
   vendorHash = "sha256-0MJlz7HAhRThn8O42yhvU3p5HgTG8AkPM0ksSjWYAC4=";
