From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ospd-openvas: 22.10.1 -> 22.10.6
Date: Mon, 16 Nov 2026 10:04:59 +0000
Message-ID: <588950.patch.74f83ca5af02@nixpkgs.nixlore.dev>
In-Reply-To: <588950@nixpkgs.nixlore.dev>
References: <588950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588950/commits/74f83ca5af024928fdce337b939227b7d3e5f450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/greenbone/ospd-openvas/releases/tag/v22.10.6
---
 pkgs/by-name/os/ospd-openvas/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/ospd-openvas/package.nix b/pkgs/by-name/os/ospd-openvas/package.nix
index 737a539d72ec..39af6391abf5 100644
--- a/pkgs/by-name/os/ospd-openvas/package.nix
+++ b/pkgs/by-name/os/ospd-openvas/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ospd-openvas";
-  version = "22.10.1";
+  version = "22.10.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "ospd-openvas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YrCYudM45xDSQRNhUfYAxFNKToMsWdGwtDYJiZ0E6+c=";
+    hash = "sha256-/+WKgIAc/Nyg1l8ttk8XBhgHXXmnWoD+bJ4B0/ulaR4=";
   };
 
   pythonRelaxDeps = [
@@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "packaging"
     "psutil"
     "python-gnupg"
+    "redis"
   ];
 
   build-system = with python3.pkgs; [ poetry-core ];
