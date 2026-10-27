From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bacpypes3: 0.0.108 -> 0.0.110
Date: Tue, 27 Oct 2026 12:48:31 +0000
Message-ID: <579643.patch.9df1655c7841@nixpkgs.nixlore.dev>
In-Reply-To: <579643@nixpkgs.nixlore.dev>
References: <579643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579643/commits/9df1655c7841df42da5984dc2812e81c000b5981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bacpypes3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
index ae5f9cf4fdab..55ca13fda97d 100644
--- a/pkgs/development/python-modules/bacpypes3/default.nix
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bacpypes3";
-  version = "0.0.108";
+  version = "0.0.110";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoelBender";
     repo = "bacpypes3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tl4lbIW2ADYtDcYLOocy0nmW5t04JKAfmbHyESPZiW0=";
+    hash = "sha256-dzZz3EYMbF1RNwANoKzKKwCezeX0tgD5dR3BQ2h4lTY=";
   };
 
   build-system = [ hatchling ];
