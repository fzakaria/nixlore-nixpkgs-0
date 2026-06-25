From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuicr: format
Date: Thu, 25 Jun 2026 19:07:46 +0000
Message-ID: <535364.patch.6ca6c80d7ff8@nixpkgs.nixlore.dev>
In-Reply-To: <535364@nixpkgs.nixlore.dev>
References: <535364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535364/commits/6ca6c80d7ff883b3fe80375bc48b336d408712e7
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuicr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index 7a17df57b567..2727432f4a1b 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuicr";
   version = "0.18.0";
 
-__structuredAttrs = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "agavra";
