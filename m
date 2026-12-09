From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.27.1 -> 1.28.2
Date: Wed, 09 Dec 2026 16:28:36 +0000
Message-ID: <599906.patch.0c4ad17ea882@nixpkgs.nixlore.dev>
In-Reply-To: <599906@nixpkgs.nixlore.dev>
References: <599906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599906/commits/0c4ad17ea882c6b3f107f77796cec3a007bf1d8f
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index db7aa7edd82d..6fba34ab56af 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.27.1";
+  version = "1.28.2";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-2D9f2sb93c4eTPIH5k/7h6a5uewnha/8N2i2cH7vDiQ=";
+    hash = "sha256-7kTZuG0gH0LEh+cWk59WjpmDQvn8BG+HXaI/mIG9Q38=";
   };
 
   nodejs = nodejs_24;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-seCi8vqvY/uYD3iVQx5FNxd9AsN6rLNl4ROZ3rbdT0U=";
+  npmDepsHash = "sha256-BDHkiXmObCZ/b70+KyhAbY/k6sz5IUllXhIJ/wD+ci0=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
