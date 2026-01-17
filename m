From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: fix build by relaxing dep
Date: Sat, 17 Jan 2026 07:32:50 +0000
Message-ID: <480936.patch.7f3d1e0c3f74@nixpkgs.nixlore.dev>
In-Reply-To: <480936@nixpkgs.nixlore.dev>
References: <480936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480936/commits/7f3d1e0c3f74ef7c9af1f2b2fc19e6c1afaa3700
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/po/poetry/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 6cb9a0cda505..3c8591cc2c2e 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "dulwich"
     "keyring"
+    "pbs-installer"
   ];
 
   dependencies = [
