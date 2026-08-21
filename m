From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncpraw: 8.0.2 -> 8.0.3
Date: Fri, 21 Aug 2026 15:40:31 +0000
Message-ID: <555108.patch.2ba148dcc121@nixpkgs.nixlore.dev>
In-Reply-To: <555108@nixpkgs.nixlore.dev>
References: <555108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555108/commits/2ba148dcc121c0195278832e5a055b737021f071
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
index 3debc38a4415..d93ca750fea4 100644
--- a/pkgs/development/python-modules/asyncpraw/default.nix
+++ b/pkgs/development/python-modules/asyncpraw/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncpraw";
-  version = "8.0.2";
+  version = "8.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncpraw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gc50zlsYp+5ooocfbfC4BhrJs4yOmOdOl9/T+ut4MMw=";
+    hash = "sha256-a09JI5fR/bln+t7trs8p3Vse6kj96sZqYN8wEbfzA14=";
   };
 
   pythonRelaxDeps = [
