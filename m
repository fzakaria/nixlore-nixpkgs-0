From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2025-12-09 -> 0-unstable-2025-12-13
Date: Tue, 16 Dec 2025 05:41:12 +0000
Message-ID: <471257.patch.7ff18eee9d61@nixpkgs.nixlore.dev>
In-Reply-To: <471257@nixpkgs.nixlore.dev>
References: <471257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471257/commits/7ff18eee9d61f31040fe1cf85370f7446e864fb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index dff683b38ba3..c80bd2c59a28 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2025-12-09";
+  version = "0-unstable-2025-12-13";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "0cf6eafda249fc99cee2df0fb57a5c5f38e92f93";
-    hash = "sha256-PBsygYaIS45t2Br3YnIEbNSQcvxuL8JdUaDoHI/2tRY=";
+    rev = "c87860217e43e2a06060fcaae5b468f6a55b9963";
+    hash = "sha256-9JSAONQe5cS/dP5GLd5TJroOPPeI7IEmt/8WDq6MP2k=";
   };
 
   nativeBuildInputs = [
