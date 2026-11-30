From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: 2.1.0 -> 2.1.1
Date: Mon, 30 Nov 2026 13:09:54 +0000
Message-ID: <595557.patch.a66847a079f0@nixpkgs.nixlore.dev>
In-Reply-To: <595557@nixpkgs.nixlore.dev>
References: <595557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595557/commits/a66847a079f044f25b477f257238f5e760ba3e7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 2c57e877643d..226400b3b040 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -5,7 +5,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "2.1.0";
+  version = "2.1.1";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication {
     owner = "akpw";
     repo = "mktxp";
     tag = "v${version}";
-    hash = "sha256-KHsjOozplUtUj3X54QCZ4pJLDWB11SKwX6KnliBrK80=";
+    hash = "sha256-hPmDT7+ywaayib2+/Ymfz44XDY3FcQ/6C3gQ8W8POzA=";
   };
 
   build-system = with python3Packages; [ setuptools ];
