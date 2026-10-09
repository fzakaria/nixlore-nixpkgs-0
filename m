From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird2: 2.19.2 -> 2.19.3
Date: Fri, 09 Oct 2026 01:12:11 +0000
Message-ID: <571941.patch.d9de61fa2a0b@nixpkgs.nixlore.dev>
In-Reply-To: <571941@nixpkgs.nixlore.dev>
References: <571941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571941/commits/d9de61fa2a0beaad230bab95d58aec7ae5cff4cc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.nic.cz/labs/bird/-/compare/v2.19.2...v2.19.3

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.19.3/NEWS
(cherry picked from commit 4bdd334c53a18462d91139bc99f8946bbb660bdf)
---
 pkgs/by-name/bi/bird2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index 0cc747099316..be98ddb1b488 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "2.19.2";
+  version = "2.19.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5C7hVUWy5QOD2r0Qcu2b2j+xxRek8NsYoWgeRm2Exis=";
+    hash = "sha256-rqkpYLt0PgC2BcQd6F/6N93kIdkxjP1cnhmmUzy6rnA=";
   };
 
   nativeBuildInputs = [
