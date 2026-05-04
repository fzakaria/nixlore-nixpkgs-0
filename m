From: "sim" <sim@deuxfleurs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onioncircuits: add missing dependency
Date: Mon, 04 May 2026 23:07:20 +0000
Message-ID: <516672.patch.a74c641b38cc@nixpkgs.nixlore.dev>
In-Reply-To: <516672@nixpkgs.nixlore.dev>
References: <516672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516672/commits/a74c641b38ccb4ad6a7c50c121022016306d959b
X-GitHub-Login: sim-random
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing `pycountry` dependency prevents the package to run.
---
 pkgs/by-name/on/onioncircuits/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onioncircuits/package.nix b/pkgs/by-name/on/onioncircuits/package.nix
index 40607c3f08a1..10b5fa1689f3 100644
--- a/pkgs/by-name/on/onioncircuits/package.nix
+++ b/pkgs/by-name/on/onioncircuits/package.nix
@@ -35,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   dependencies = with python3.pkgs; [
     pygobject3
     stem
+    pycountry
   ];
 
   postInstall = ''
