From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cfclient: unbreak, relax build dep
Date: Wed, 03 Sep 2025 14:55:26 +0000
Message-ID: <439883.patch.90a7733d6f4c@nixpkgs.nixlore.dev>
In-Reply-To: <439883@nixpkgs.nixlore.dev>
References: <439883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439883/commits/90a7733d6f4c00d822caf62569707db0385a2788
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfclient/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cf/cfclient/package.nix b/pkgs/by-name/cf/cfclient/package.nix
index d744757fe5d5..6443e83082d6 100644
--- a/pkgs/by-name/cf/cfclient/package.nix
+++ b/pkgs/by-name/cf/cfclient/package.nix
@@ -37,6 +37,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "numpy"
     "pyqt6"
+    "pyzmq"
     "vispy"
   ];
 
