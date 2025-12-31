From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apx: fix goModules hash
Date: Wed, 31 Dec 2025 17:40:06 +0000
Message-ID: <475681.patch.51441e0ac37b@nixpkgs.nixlore.dev>
In-Reply-To: <475681@nixpkgs.nixlore.dev>
References: <475681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475681/commits/51441e0ac37bde0d2848e494393440e2c13825ed
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-WBAwyDODMrUDlgonRbxaNQ+aN8K6YicY2JVArXDJem8= -> sha256-v+Cq+r7uzHrfUtyEipIPGec3WBprUTq9Uyvm8BbZtbM=
---
 pkgs/by-name/cr/crun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 6c2fa30a251b..857a28012703 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "containers";
     repo = "crun";
     tag = finalAttrs.version;
-    hash = "sha256-WBAwyDODMrUDlgonRbxaNQ+aN8K6YicY2JVArXDJem8=";
+    hash = "sha256-v+Cq+r7uzHrfUtyEipIPGec3WBprUTq9Uyvm8BbZtbM=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
