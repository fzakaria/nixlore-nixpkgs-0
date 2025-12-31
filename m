From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: fix src hash
Date: Wed, 31 Dec 2025 17:53:36 +0000
Message-ID: <475684.patch.df99c4b0183d@nixpkgs.nixlore.dev>
In-Reply-To: <475684@nixpkgs.nixlore.dev>
References: <475684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475684/commits/df99c4b0183d73e52aa2d4d8ed2938086cbf401b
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
