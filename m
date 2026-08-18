From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yersinia: unstable-2022-11-20 -> 0.8.2
Date: Tue, 18 Aug 2026 15:20:24 +0000
Message-ID: <553968.patch.13545d3479dd@nixpkgs.nixlore.dev>
In-Reply-To: <553968@nixpkgs.nixlore.dev>
References: <553968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553968/commits/13545d3479ddad7f5db9a355f1f7683071cd8f38
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yersinia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ye/yersinia/package.nix b/pkgs/by-name/ye/yersinia/package.nix
index 83eca37d529a..d4da6aa60238 100644
--- a/pkgs/by-name/ye/yersinia/package.nix
+++ b/pkgs/by-name/ye/yersinia/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "yersinia";
-  version = "unstable-2022-11-20";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "tomac";
