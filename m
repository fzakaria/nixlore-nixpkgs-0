From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exificient: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 13:51:17 +0000
Message-ID: <475606.patch.ffe118245d54@nixpkgs.nixlore.dev>
In-Reply-To: <475606@nixpkgs.nixlore.dev>
References: <475606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475606/commits/ffe118245d54e6c1c1bad9a8d57f770626580254
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-/72Pi8WbKhPXu7Zb9r30znY1FHJc7FM42f7uQJqJnWo= -> sha256-Ktf8UdmL1Fvo0YGcME8Asw9gpqGhHrD+F4C7Bi/oYKc=
---
 pkgs/by-name/ex/exificient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exificient/package.nix b/pkgs/by-name/ex/exificient/package.nix
index f64ee15654ad..dd74522755e1 100644
--- a/pkgs/by-name/ex/exificient/package.nix
+++ b/pkgs/by-name/ex/exificient/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-XrlZQf2BamYw8u1S2qQ6jV9mgyCEjBxKqPZCXMJzXmc=";
   };
 
-  mvnHash = "sha256-/72Pi8WbKhPXu7Zb9r30znY1FHJc7FM42f7uQJqJnWo=";
+  mvnHash = "sha256-Ktf8UdmL1Fvo0YGcME8Asw9gpqGhHrD+F4C7Bi/oYKc=";
 
   mvnParameters = "package assembly:single -Dmaven.test.skip=true";
 
