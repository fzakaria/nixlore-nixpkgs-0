From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] home-assistant.python3Packages.pytest-homeassistant-custom-component: 0.13.371 -> 0.13.373
Date: Fri, 16 Oct 2026 21:02:23 +0000
Message-ID: <574983.patch.6acd72d4d7b5@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/6acd72d4d7b5066dcdb1c89b23b0a58e7f2fe13c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/compare/0.13.371...0.13.373

Changelog: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/blob/0.13.373/CHANGELOG.md
---
 .../home-assistant/pytest-homeassistant-custom-component.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index 8e9650ff2c7c..99c330fed3a0 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-homeassistant-custom-component";
-  version = "0.13.371";
+  version = "0.13.373";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "MatthewFlamm";
     repo = "pytest-homeassistant-custom-component";
     tag = version;
-    hash = "sha256-xindxCCCY+eJfZPkXkTzJTwkSmkOUHsaisgM4uoV0AY=";
+    hash = "sha256-VPbkr4nH7oxSqP90jeQIAeWyMnhvyN67vq489DJh7xU=";
   };
 
   patches = [
