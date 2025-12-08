From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cron-converter: 1.3.0 -> 1.3.1
Date: Mon, 08 Dec 2025 04:00:59 +0000
Message-ID: <468867.patch.8a2b6f3f462b@nixpkgs.nixlore.dev>
In-Reply-To: <468867@nixpkgs.nixlore.dev>
References: <468867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468867/commits/8a2b6f3f462b5fabbff64f4e00d6210c5307bb04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cron-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cron-converter/default.nix b/pkgs/development/python-modules/cron-converter/default.nix
index 188f4028162a..64622f735215 100644
--- a/pkgs/development/python-modules/cron-converter/default.nix
+++ b/pkgs/development/python-modules/cron-converter/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "cron-converter";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sonic0";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-o5rqzOP1svAMj0R6qhMui3uYgyEJEGQOaA8cy5U77hk=";
+    hash = "sha256-zNDEBckvSwnqBfNyh5Gv7ICOsPaSx2NKl92ZlyDfukw=";
   };
 
   postPatch = ''
