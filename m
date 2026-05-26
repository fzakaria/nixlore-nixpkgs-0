From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolichess: 1.2.0 -> 1.3.0
Date: Tue, 26 May 2026 09:30:47 +0000
Message-ID: <524375.patch.e7d163b4e6e6@nixpkgs.nixlore.dev>
In-Reply-To: <524375@nixpkgs.nixlore.dev>
References: <524375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524375/commits/e7d163b4e6e6f6c550b14aaf065dfba3adb2cfe1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolichess/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiolichess/default.nix b/pkgs/development/python-modules/aiolichess/default.nix
index 117589863d88..18ffcab02d98 100644
--- a/pkgs/development/python-modules/aiolichess/default.nix
+++ b/pkgs/development/python-modules/aiolichess/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolichess";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aryanhasgithub";
     repo = "aiolichess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCrvDNlq0i2FBD6Ouiue3BQcTuIV80Z8MT/5mOjTr3w=";
+    hash = "sha256-cJuaEjapvmmRypJHvkveBxjAvGpkq0tjguXJLktnb74=";
   };
 
   build-system = [ hatchling ];
