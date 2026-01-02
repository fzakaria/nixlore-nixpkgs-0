From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlfmt: 1.2.0 -> 1.3.0
Date: Fri, 02 Jan 2026 02:17:44 +0000
Message-ID: <476101.patch.9b47c93a08f5@nixpkgs.nixlore.dev>
In-Reply-To: <476101@nixpkgs.nixlore.dev>
References: <476101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476101/commits/9b47c93a08f59e6c725462b1dc8cc8d7389415b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smlfmt/package.nix b/pkgs/by-name/sm/smlfmt/package.nix
index cfe0692d79ec..e00962e84a42 100644
--- a/pkgs/by-name/sm/smlfmt/package.nix
+++ b/pkgs/by-name/sm/smlfmt/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "smlfmt";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "shwestrick";
     repo = "smlfmt";
     rev = "v${version}";
-    hash = "sha256-QdpEsypkCzR/OwllKFLjz3/JvzV0OlGiqXUnS7iGD5A=";
+    hash = "sha256-k3sAz1auKJpta1RdLX3ugSrc9ibVQJOCOPVmTYS/AZY=";
   };
 
   nativeBuildInputs = [ mlton ];
