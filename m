From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsx: 4.23.12 -> 4.23.15
Date: Sun, 30 Aug 2026 03:57:13 +0000
Message-ID: <557899.patch.7b19819b6b03@nixpkgs.nixlore.dev>
In-Reply-To: <557899@nixpkgs.nixlore.dev>
References: <557899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557899/commits/7b19819b6b0339373e79e81bb5b4a6546fbba747
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 94b18bd2768f..c442bb8108dd 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsx";
-  version = "4.23.12";
+  version = "4.23.15";
 
   src = fetchFromGitHub {
     owner = "privatenumber";
     repo = "tsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hHiJaLyCJwxSV1fc9Zpn/JHmvRS2fhT1XmL+B94+axw=";
+    hash = "sha256-NSrVm7zWcQUMRyxN2TwWvS3rjGwpp68n1e4zaAkc2ao=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm';
     fetcherVersion = 3;
-    hash = "sha256-KysktlAKCChQW0CwI8qsVJu2rEmMwF+eVNvxuzAYLis=";
+    hash = "sha256-PZ20eNLMaAq0e+P8W4o7jvVSb3YGF56qalqrxwducVc=";
   };
 
   nativeBuildInputs = [
