From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mmixware: 1.0-unstable-2021-06-18 -> 1.0-unstable-2025-06-30
Date: Sat, 28 Mar 2026 05:05:01 +0000
Message-ID: <504287.patch.06f96ff02cde@nixpkgs.nixlore.dev>
In-Reply-To: <504287@nixpkgs.nixlore.dev>
References: <504287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504287/commits/06f96ff02cdef81fb2f2e1e4b240fa0d421e57bf
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmixware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
index 505f0d9726e6..c7dc99a1b342 100644
--- a/pkgs/by-name/mm/mmixware/package.nix
+++ b/pkgs/by-name/mm/mmixware/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation {
   pname = "mmixware";
-  version = "1.0-unstable-2021-06-18";
+  version = "1.0-unstable-2025-06-30";
 
   src = fetchFromGitLab {
     domain = "gitlab.lrz.de";
     owner = "mmix";
     repo = "mmixware";
-    rev = "7c790176d50d13ae2422fa7457ccc4c2d29eba9b";
-    sha256 = "sha256-eSwHiJ5SP/Nennalv4QFTgVnM6oan/DWDZRqtk0o6Z0=";
+    rev = "9205420225f4227462e37e298ee482a5c37e9c23";
+    sha256 = "sha256-u6eGc+R9xsr4sMslj1ytgSUY54qSOONEc3QtbY2r+8A=";
   };
 
   hardeningDisable = [ "format" ];
