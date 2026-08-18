From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperledger-fabric: 2.5.13 -> 3.1.5
Date: Tue, 18 Aug 2026 14:31:51 +0000
Message-ID: <553946.patch.2546c6f3428a@nixpkgs.nixlore.dev>
In-Reply-To: <553946@nixpkgs.nixlore.dev>
References: <553946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553946/commits/2546c6f3428ad2100bf1f9f53a1efe7a98d171a9
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperledger-fabric/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperledger-fabric/package.nix b/pkgs/by-name/hy/hyperledger-fabric/package.nix
index 53eff41a9d80..aa2c0f84a253 100644
--- a/pkgs/by-name/hy/hyperledger-fabric/package.nix
+++ b/pkgs/by-name/hy/hyperledger-fabric/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyperledger-fabric";
-  version = "2.5.13";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "hyperledger";
     repo = "fabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLDafeDe7eXuVZ8JqGYIr5Y5YicsR3PaDX/UeSqg8Vw=";
+    hash = "sha256-UKkGt+FzEgTitCHeaRRigc33oe9qe9zoQNt9QZQEA88=";
   };
 
   vendorHash = null;
