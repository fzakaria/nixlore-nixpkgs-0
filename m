From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.busylight-for-humans: 1.0.1 -> 1.0.3
Date: Fri, 30 Oct 2026 21:35:15 +0000
Message-ID: <581146.patch.1128b525283e@nixpkgs.nixlore.dev>
In-Reply-To: <581146@nixpkgs.nixlore.dev>
References: <581146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581146/commits/1128b525283e2bffbd54a87afe906251ce3bc297
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JnyJny/busylight/blob/busylight-cli/v1.0.3/packages/busylight/CHANGELOG.md
---
 .../python-modules/busylight-for-humans/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index 4d1506861257..8b2517a842d5 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -20,17 +20,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "busylight-for-humans";
-  version = "1.0.1";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JnyJny";
     repo = "busylight";
     tag = "busylight-cli/v${finalAttrs.version}";
-    hash = "sha256-h+YPrcf32SgzdQDYCeQlh4enzsXfsHr470W3tiFBO7g=";
+    hash = "sha256-mEAtNu6lBe7N+Cf02vGQLdeHzT+zfTbN4G7yk1ak77Q=";
     rootDir = "packages/busylight";
   };
 
+  pythonRelaxDeps = [ "typer" ];
+
   build-system = [ uv-build ];
 
   dependencies = [
