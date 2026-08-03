From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworxcloud: add pyprojectVersionPatchHook
Date: Mon, 03 Aug 2026 06:54:45 +0000
Message-ID: <548705.patch.30c69182cd02@nixpkgs.nixlore.dev>
In-Reply-To: <548705@nixpkgs.nixlore.dev>
References: <548705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548705/commits/30c69182cd02f589a40f594a86377c204bbd7c40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyworxcloud/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index 9094d60fe0ce..17c6ba8e37de 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   poetry-core,
   paho-mqtt,
+  pyprojectVersionPatchHook,
   requests,
   urllib3,
   tzdata,
@@ -27,6 +28,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     awsiotsdk
