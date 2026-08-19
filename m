From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitebophir: 1.19.1 -> 2.17.0
Date: Wed, 19 Aug 2026 12:28:31 +0000
Message-ID: <554284.patch.c388349bac64@nixpkgs.nixlore.dev>
In-Reply-To: <554284@nixpkgs.nixlore.dev>
References: <554284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554284/commits/c388349bac6431d7ec21596e37aa6e20f97fe11b
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whitebophir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whitebophir/package.nix b/pkgs/by-name/wh/whitebophir/package.nix
index a25476bba334..5d5a52fd8110 100644
--- a/pkgs/by-name/wh/whitebophir/package.nix
+++ b/pkgs/by-name/wh/whitebophir/package.nix
@@ -8,18 +8,18 @@
 
 buildNpmPackage rec {
   pname = "whitebophir";
-  version = "1.19.1";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "lovasoa";
     repo = "whitebophir";
     rev = "v${version}";
-    hash = "sha256-4T7s9WrpyHVPcw0QY0C0sczDJYKzA4bAAfEv8q2pOy4=";
+    hash = "sha256-A4w4dJHsYdBXClX0ZAb/th66uVD7zq+2AfnNXClIf44=";
   };
 
   inherit nodejs;
 
-  npmDepsHash = "sha256-mKDkkX7vWrnfEg1D65bqn/MtyUS0DKjTtkDW6ebso7g=";
+  npmDepsHash = "sha256-fXpv3CZsyHaCifyvbu1mXrJg1vLfTXaw+802FFv4eRQ=";
 
   # geckodriver tries to access network
   npmFlags = [ "--ignore-scripts" ];
