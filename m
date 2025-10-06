From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh2md: 2.3.1 -> 2.5.1
Date: Mon, 06 Oct 2025 03:30:05 +0000
Message-ID: <449011.patch.4e07557fbe7f@nixpkgs.nixlore.dev>
In-Reply-To: <449011@nixpkgs.nixlore.dev>
References: <449011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449011/commits/4e07557fbe7ffb73de1d8b60b150353315877393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh2md/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh2md/package.nix b/pkgs/by-name/gh/gh2md/package.nix
index 8683047dffdc..eb378f4c4feb 100644
--- a/pkgs/by-name/gh/gh2md/package.nix
+++ b/pkgs/by-name/gh/gh2md/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gh2md";
-  version = "2.3.1";
+  version = "2.5.1";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-B7IB1TWfZ0StH2zo/tXfDAaPlgLvr4ciIv7B8EQyp8w=";
+    hash = "sha256-01r/x9SrxCUN/wrEAWopHDAEEJdwKiWL9mERylaNAlA=";
   };
 
   build-system = with python3Packages; [
