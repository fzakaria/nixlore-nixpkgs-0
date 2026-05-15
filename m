From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silice: 0-unstable-2025-10-02 -> 0-unstable-2026-05-11
Date: Fri, 15 May 2026 16:47:08 +0000
Message-ID: <520554.patch.f2e0a154502f@nixpkgs.nixlore.dev>
In-Reply-To: <520554@nixpkgs.nixlore.dev>
References: <520554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520554/commits/f2e0a154502f7fdacf649b4d2d82b03894b574a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
index 0e50623c659d..901c238185db 100644
--- a/pkgs/by-name/si/silice/package.nix
+++ b/pkgs/by-name/si/silice/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "silice";
-  version = "0-unstable-2025-10-02";
+  version = "0-unstable-2026-05-11";
 
   src = fetchFromGitHub {
     owner = "sylefeb";
     repo = "silice";
-    rev = "73bebc454ef36cf447a99b5c50409af171675279";
-    hash = "sha256-GsIOs41wUjq1IYZcrASMEHAvS2/vJeJRK7I/cqSgzYY=";
+    rev = "b8ac31f86176f209f591d15d56c701b4dcb65d35";
+    hash = "sha256-xN0FfL6Fof9jS+nOz/B0rRErAdJonXKITuCSq32CU+Y=";
     fetchSubmodules = true;
   };
 
