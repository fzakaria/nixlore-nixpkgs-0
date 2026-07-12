From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yams: use tag and SRI hash in src
Date: Sun, 12 Jul 2026 05:55:33 +0000
Message-ID: <540960.patch.5e9b29e3e8cb@nixpkgs.nixlore.dev>
In-Reply-To: <540960@nixpkgs.nixlore.dev>
References: <540960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540960/commits/5e9b29e3e8cbd1f7d375971938308ad801a8c108
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yams/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 42152f64b095..07a8b691d090 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -13,8 +13,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Berulacks";
     repo = "yams";
-    rev = finalAttrs.version;
-    sha256 = "1zkhcys9i0s6jkaz24an690rvnkv1r84jxpaa84sf46abi59ijh8";
+    tag = finalAttrs.version;
+    hash = "sha256-CMqYSlzKEKcJUup2SVAOe9qdQTJWEfHVlEaDmLRncP4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
