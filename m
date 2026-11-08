From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_nixtamal:_3.0.0_=E2=86=92_3.1.0?=
Date: Sun, 08 Nov 2026 14:34:25 +0000
Message-ID: <584961.patch.13272b859f8a@nixpkgs.nixlore.dev>
In-Reply-To: <584961@nixpkgs.nixlore.dev>
References: <584961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584961/commits/13272b859f8a47bc878373aeaa149a3d72310cd4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index abeb71700ff2..6cde08d45044 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -34,7 +34,7 @@ let
 in
 ocPkgs.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "3.0.0";
+  version = "3.1.0";
   release_year = 2026;
 
   minimalOCamlVersion = "5.4";
@@ -43,7 +43,7 @@ ocPkgs.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-CSnmSN8TD0a8TKbJPs0vggh11XMqf9GpKP/Du04a1b8=";
+    hash = "sha256-AW9jcfnGM1Wi3bPKBfP8rZXjRAbwn8FIlue3SxgWGIA=";
   };
 
   nativeBuildInputs = [
