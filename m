From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-sse: 0.5.3 -> 0.6.0b0
Date: Sat, 25 Apr 2026 12:35:00 +0000
Message-ID: <513360.patch.f2490d13d9e9@nixpkgs.nixlore.dev>
In-Reply-To: <513360@nixpkgs.nixlore.dev>
References: <513360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513360/commits/f2490d13d9e93f04c213bc2e7219480da219d72c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-sse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-sse/default.nix b/pkgs/development/python-modules/requests-sse/default.nix
index fe985428c205..24b86166b9b7 100644
--- a/pkgs/development/python-modules/requests-sse/default.nix
+++ b/pkgs/development/python-modules/requests-sse/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "requests-sse";
-  version = "0.5.3";
+  version = "0.6.0b0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "overcat";
     repo = "requests-sse";
     tag = finalAttrs.version;
-    hash = "sha256-+Zv7k+cYux7aBZk9MN7ySZh+pQUHNa6KjwxQ4l4aFxA=";
+    hash = "sha256-JflM6Rx9TFS7EsusqBJViDvk3X3YAawzI75jn84cbZM=";
   };
 
   build-system = [
