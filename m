From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: 06.03.06 -> 06.03.09
Date: Fri, 27 Nov 2026 23:10:48 +0000
Message-ID: <594378.patch.4d993fef096a@nixpkgs.nixlore.dev>
In-Reply-To: <594378@nixpkgs.nixlore.dev>
References: <594378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594378/commits/4d993fef096aaf3020342eec44dac1b8ac3b3c06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 7a5283e7c96a..aeb4a7e38e18 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -16,11 +16,11 @@
 
 tcl.mkTclDerivation (finalAttrs: {
   pname = "remind";
-  version = "06.03.06";
+  version = "06.03.09";
 
   src = fetchzip {
     url = "https://dianne.skoll.ca/projects/remind/download/remind-${finalAttrs.version}.tar.gz";
-    hash = "sha256-5x6SbABTQHAu61/Cg0PJgY5k9py/YsrN0bNxEoSSEhI=";
+    hash = "sha256-p/WyFjY1iv6aC3Az5CINBes/F7dwYRfVINqsWF2ktyE=";
   };
 
   buildInputs = [
