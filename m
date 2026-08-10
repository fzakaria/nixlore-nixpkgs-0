From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komga: 1.25.0 -> 1.26.1
Date: Mon, 10 Aug 2026 07:45:52 +0000
Message-ID: <551035.patch.c34fe3d767c9@nixpkgs.nixlore.dev>
In-Reply-To: <551035@nixpkgs.nixlore.dev>
References: <551035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551035/commits/c34fe3d767c9656df101070ffe7df6b1ddbeba04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index ea35ad3bfd2b..52c373251c3b 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "komga";
-  version = "1.25.0";
+  version = "1.26.1";
 
   src = fetchurl {
     url = "https://github.com/gotson/${pname}/releases/download/${version}/${pname}-${version}.jar";
-    sha256 = "sha256-NlL5rBpCFbiZ+HHNoOgLE0Ht3lXXul2qIb8rq9qEzhM=";
+    sha256 = "sha256-pqFKYMw1+xRIdani4KWIhrabLixfxKiJJDIpA/5ic+A=";
   };
 
   nativeBuildInputs = [
