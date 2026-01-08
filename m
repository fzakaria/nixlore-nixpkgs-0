From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lichess-bot: 2025.12.23.1 -> 2026.1.7.1
Date: Thu, 08 Jan 2026 06:34:58 +0000
Message-ID: <477980.patch.2da1c6a3d08e@nixpkgs.nixlore.dev>
In-Reply-To: <477980@nixpkgs.nixlore.dev>
References: <477980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477980/commits/2da1c6a3d08e97b2405bba72c2f84e03c0ad9bbb
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lichess-bot-devs/lichess-bot/compare/6ea42dfaffa65efea0da09d94b058853d724a989...c2a71a74357386e2219a87da311950e432fcaf2d
---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 447202dca3e3..19c01bc5ca71 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2025.12.23.1";
+  version = "2026.1.7.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "6ea42dfaffa65efea0da09d94b058853d724a989";
-    hash = "sha256-G8DiW96mRnvmmmRALRcYDnjLilQIRqH5m6+aTluhohI=";
+    rev = "c2a71a74357386e2219a87da311950e432fcaf2d";
+    hash = "sha256-dzpU4VAuOlzBk4bn7iUxJ1hdqYfxb0XqTbtNhTjGWLI=";
   };
 
   propagatedBuildInputs = with python3Packages; [
