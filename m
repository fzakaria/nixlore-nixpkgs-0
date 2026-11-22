From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioconsole: 0.8.2 -> 0.9.0
Date: Sun, 22 Nov 2026 07:59:17 +0000
Message-ID: <591629.patch.e7cba0ee282c@nixpkgs.nixlore.dev>
In-Reply-To: <591629@nixpkgs.nixlore.dev>
References: <591629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591629/commits/e7cba0ee282cd8fe6996132fae9b0793ff011a50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioconsole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioconsole/default.nix b/pkgs/development/python-modules/aioconsole/default.nix
index feb54863d310..ccc6371b9700 100644
--- a/pkgs/development/python-modules/aioconsole/default.nix
+++ b/pkgs/development/python-modules/aioconsole/default.nix
@@ -19,14 +19,14 @@
 # wrapped to be able to find aioconsole and any other packages.
 buildPythonPackage (finalAttrs: {
   pname = "aioconsole";
-  version = "0.8.2";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vxgmichel";
     repo = "aioconsole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j4nzt8mvn+AYObh1lvgxS8wWK662KN+OxjJ2b5ZNAcQ=";
+    hash = "sha256-p1LGuD73S1oCxRZC7a/MqQCa1LQzu7iEsalRYat+mqQ=";
   };
 
   postPatch = ''
