From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lichess-bot: 2026.1.7.1 -> 2026.1.11.1
Date: Thu, 08 Jan 2026 06:34:59 +0000
Message-ID: <477980.patch.1c7e94b2450d@nixpkgs.nixlore.dev>
In-Reply-To: <477980@nixpkgs.nixlore.dev>
References: <477980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477980/commits/1c7e94b2450d22cfd9f035aa7798da2a8d373e1d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lichess-bot-devs/lichess-bot/compare/c2a71a74357386e2219a87da311950e432fcaf2d...96afce91316ba1243290408f2eeb6cd89778e8ff
---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 19c01bc5ca71..2cf5fa711c8b 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.1.7.1";
+  version = "2026.1.11.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "c2a71a74357386e2219a87da311950e432fcaf2d";
-    hash = "sha256-dzpU4VAuOlzBk4bn7iUxJ1hdqYfxb0XqTbtNhTjGWLI=";
+    rev = "96afce91316ba1243290408f2eeb6cd89778e8ff";
+    hash = "sha256-eE6b4VWhBqWjrF028om0NE/UN9+4sI7PoZp4eV6hRcE=";
   };
 
   propagatedBuildInputs = with python3Packages; [
