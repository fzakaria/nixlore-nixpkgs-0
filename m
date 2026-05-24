From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] psrecord: 1.2 -> 1.4
Date: Sun, 24 May 2026 21:52:44 +0000
Message-ID: <523791.patch.d678f570f0db@nixpkgs.nixlore.dev>
In-Reply-To: <523791@nixpkgs.nixlore.dev>
References: <523791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523791/commits/d678f570f0db627853794fe1a732208cfe97d659
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/psrecord/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/psrecord/default.nix b/pkgs/tools/misc/psrecord/default.nix
index 8ad799f85d67..53a14136e88d 100644
--- a/pkgs/tools/misc/psrecord/default.nix
+++ b/pkgs/tools/misc/psrecord/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonApplication rec {
   pname = "psrecord";
-  version = "1.2";
+  version = "1.4";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5d48410e543b71e5dc4677705acc2a753db65814d3ccbdfbca8d5d3a09b053b1";
+    sha256 = "sha256-WXcYVIi1ZwI5xziVGcqEy5BN3fEQH/825EWJjYcUVLE=";
   };
 
   propagatedBuildInputs = [
