From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bird3: 3.3.2 -> 3.3.3
Date: Mon, 05 Oct 2026 11:58:25 +0000
Message-ID: <570487.patch.3eaebcd2e8fa@nixpkgs.nixlore.dev>
In-Reply-To: <570487@nixpkgs.nixlore.dev>
References: <570487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570487/commits/3eaebcd2e8faaed557fb3e4e918689cc7dc51162
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.nic.cz/labs/bird/-/compare/v3.3.2...v3.3.3

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v3.3.3/NEWS
---
 pkgs/by-name/bi/bird3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index 9f84375e3648..e50dc5e78da4 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qrzi8uYZiohpIRosdPQXxnDu6fP3V9i8PPo8BV8XTZI=";
+    hash = "sha256-r1LZbQdvH9dcD2sA5C+GRHl27f5ftp2rjhQsbzdFXz8=";
   };
 
   nativeBuildInputs = [
