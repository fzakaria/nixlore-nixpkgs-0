From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2025-07-20 -> 0-unstable-2025-08-18
Date: Mon, 18 Aug 2025 14:58:34 +0000
Message-ID: <434749.patch.c7abe9d3dace@nixpkgs.nixlore.dev>
In-Reply-To: <434749@nixpkgs.nixlore.dev>
References: <434749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434749/commits/c7abe9d3dace9e725dbc1c2dadd2f4ced2a4be69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 796809cf5173..8207d98a9b7e 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2025-07-20";
+  version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "7feda92636c9d5b5e7decceee1273dd18b6cc31b";
-    hash = "sha256-cfDwdE2CA69dSg59Sn1TKk3OWxvoTIm/KCiKfgzokVU=";
+    rev = "f9381ed2e3da2ede96cb18d8ed80700f2ee0dc8e";
+    hash = "sha256-lwAzxMQZFxQtuDWPcn+OFG8HbXPK4MU9VKfn6eayYGg=";
   };
 
   patches = [
