From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/20]_h2o:_2.3.0-rolling-2026-10-17_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-20?=
Date: Fri, 06 Nov 2026 08:12:45 +0000
Message-ID: <583911.patch.204c25fe8c4b@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/204c25fe8c4bebbf95f976ccc91e802ce7c7bea9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc89fd2a622c4a9319e49ca4f2cd264247e0cf66)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index b0206d8131f1..d3219a47d086 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-17";
+  version = "2.3.0-rolling-2026-10-20";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "9d0c2e2786faa93c0a54095ce9a54a95379f9a97";
-    hash = "sha256-kxgdLuBAOBKkL1IX2j90V/L/OmAXU1q7ubEwqj0qbrA=";
+    rev = "7a5ede4baec1bb7f2c6bf4efdcb3eebd1bc2aaa7";
+    hash = "sha256-VMLbvNxVjlfbV4DURSwfAtT6pJ6NCIeAMtOvo8VCrDk=";
   };
 
   outputs = [
