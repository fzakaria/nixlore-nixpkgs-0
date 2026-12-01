From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bird2: 2.19.3 -> 2.19.4
Date: Tue, 01 Dec 2026 12:23:41 +0000
Message-ID: <596085.patch.14ece91c7fb5@nixpkgs.nixlore.dev>
In-Reply-To: <596085@nixpkgs.nixlore.dev>
References: <596085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596085/commits/14ece91c7fb5212ee22c0e483130d91159104714
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.19.4/NEWS

Not-cherry-picked-because: different version then for unstable and 26.11
---
 pkgs/by-name/bi/bird2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index be98ddb1b488..e56f667fa4fb 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "2.19.3";
+  version = "2.19.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rqkpYLt0PgC2BcQd6F/6N93kIdkxjP1cnhmmUzy6rnA=";
+    hash = "sha256-iLDHu8RSBqFPqPNqFG1jtDBQFnkvo6vRPtqCJAVZgpU=";
   };
 
   nativeBuildInputs = [
