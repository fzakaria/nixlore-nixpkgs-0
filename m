From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuya-device-handlers: 0.0.27 -> 0.0.31
Date: Wed, 16 Sep 2026 07:47:08 +0000
Message-ID: <563803.patch.7ec41373acb2@nixpkgs.nixlore.dev>
In-Reply-To: <563803@nixpkgs.nixlore.dev>
References: <563803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563803/commits/7ec41373acb22cbfb110e17195d0a00bb70852e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-device-handlers/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-handlers/default.nix b/pkgs/development/python-modules/tuya-device-handlers/default.nix
index 6235485e20e8..63ea83f189ee 100644
--- a/pkgs/development/python-modules/tuya-device-handlers/default.nix
+++ b/pkgs/development/python-modules/tuya-device-handlers/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tuya-device-handlers";
-  version = "0.0.27";
+  version = "0.0.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "tuya-device-handlers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O5rRzUrNEQvaX4BK+n8V8/tWXHwmf0ZiJ9LEBOFY5eo=";
+    hash = "sha256-p9/PVw4QgVvqFKGJw/xQihBSbwxBVvErPaXvVyjm0z4=";
   };
 
   nativeBuildInputs = [
