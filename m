From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsight: relax dependency rich
Date: Fri, 07 Aug 2026 18:06:14 +0000
Message-ID: <550260.patch.4f65b257db7b@nixpkgs.nixlore.dev>
In-Reply-To: <550260@nixpkgs.nixlore.dev>
References: <550260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550260/commits/4f65b257db7b2a8129524bd0fc1b3600ebb2f08c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnsight/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dnsight/default.nix b/pkgs/development/python-modules/dnsight/default.nix
index 4e70216ef133..0dbaa3de94b5 100644
--- a/pkgs/development/python-modules/dnsight/default.nix
+++ b/pkgs/development/python-modules/dnsight/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "cryptography"
+    "rich"
     "typer"
   ];
 
