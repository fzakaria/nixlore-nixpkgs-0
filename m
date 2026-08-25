From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catnest: 0.2.1 -> 0.3.0
Date: Tue, 25 Aug 2026 18:21:01 +0000
Message-ID: <556479.patch.100b624f490f@nixpkgs.nixlore.dev>
In-Reply-To: <556479@nixpkgs.nixlore.dev>
References: <556479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556479/commits/100b624f490f12678ee071f99eaadb81bdb61886
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catnest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catnest/package.nix b/pkgs/by-name/ca/catnest/package.nix
index 8c78f1786416..0be4f468b05b 100644
--- a/pkgs/by-name/ca/catnest/package.nix
+++ b/pkgs/by-name/ca/catnest/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "catnest";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "eweOS";
     repo = "catnest";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/t1clnxBNU5lfTjtUbt5eOl5KPeAfG8Hq6jBVMqkkWY=";
+    hash = "sha256-rMIZZtsBX7Tyeg/HMj9fOU6d/VCdTHHiBeHGPtYFNu8=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
