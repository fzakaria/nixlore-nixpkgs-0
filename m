From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.trectools: migrate to pyproject
Date: Sun, 30 Aug 2026 12:39:23 +0000
Message-ID: <558006.patch.203eed333ca5@nixpkgs.nixlore.dev>
In-Reply-To: <558006@nixpkgs.nixlore.dev>
References: <558006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558006/commits/203eed333ca51aa7b3c00c14422c6f279fea505a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/trectools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
index 8ac9550f2076..bd4c87e3d4fe 100644
--- a/pkgs/development/python-modules/trectools/default.nix
+++ b/pkgs/development/python-modules/trectools/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage {
   pname = "trectools";
   version = "0.0.50";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joaopalotti";
