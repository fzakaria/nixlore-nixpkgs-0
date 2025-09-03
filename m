From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ospd-openvas: unbreak, relax build dep
Date: Wed, 03 Sep 2025 15:04:39 +0000
Message-ID: <439885.patch.03deadf1ad6f@nixpkgs.nixlore.dev>
In-Reply-To: <439885@nixpkgs.nixlore.dev>
References: <439885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439885/commits/03deadf1ad6f7e82a59ace582f83b3861c76fd6d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305622653
---
 pkgs/by-name/os/ospd-openvas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/os/ospd-openvas/package.nix b/pkgs/by-name/os/ospd-openvas/package.nix
index c4017f2e521e..0900aa4a1250 100644
--- a/pkgs/by-name/os/ospd-openvas/package.nix
+++ b/pkgs/by-name/os/ospd-openvas/package.nix
@@ -18,6 +18,7 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "defusedxml"
+    "lxml"
     "packaging"
     "psutil"
     "python-gnupg"
