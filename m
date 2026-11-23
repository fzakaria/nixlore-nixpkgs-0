From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuya-device-handlers: 0.0.34 -> 2026.12.2
Date: Mon, 23 Nov 2026 12:10:50 +0000
Message-ID: <592093.patch.90e01fc93dfe@nixpkgs.nixlore.dev>
In-Reply-To: <592093@nixpkgs.nixlore.dev>
References: <592093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592093/commits/90e01fc93dfe1ec6f2262fe13bca1ea0037dd1e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-device-handlers/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-handlers/default.nix b/pkgs/development/python-modules/tuya-device-handlers/default.nix
index ceee4429c31e..9cc900860ca7 100644
--- a/pkgs/development/python-modules/tuya-device-handlers/default.nix
+++ b/pkgs/development/python-modules/tuya-device-handlers/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tuya-device-handlers";
-  version = "0.0.34";
+  version = "2026.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "tuya-device-handlers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0O3v43Veqxvnwt5bSJ9ZkLjE5TmNWljNOOO1Srd4NBs=";
+    hash = "sha256-p4SdI2rbrh+nZhEtrLi2i9NFkb4SssLXqW5Y7xoTa2w=";
   };
 
   postPatch = ''
