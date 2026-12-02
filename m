From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flink: 2.3.0 -> 2.3.1
Date: Wed, 02 Dec 2026 12:46:51 +0000
Message-ID: <596589.patch.aae3c5813afe@nixpkgs.nixlore.dev>
In-Reply-To: <596589@nixpkgs.nixlore.dev>
References: <596589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596589/commits/aae3c5813afef2224c29a4dcfb2c8944b1a80cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flink/package.nix b/pkgs/by-name/fl/flink/package.nix
index beee89cb9f1e..dc260b35049b 100644
--- a/pkgs/by-name/fl/flink/package.nix
+++ b/pkgs/by-name/fl/flink/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "flink";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchurl {
     url = "mirror://apache/flink/${pname}-${version}/${pname}-${version}-bin-scala_2.12.tgz";
-    sha256 = "sha256-tShksMQqNjitsIlbl1QqPKggoMPe/ameum5FwvjKSWo=";
+    sha256 = "sha256-L9ojWAdM6Ian0fhpr/cPKucuIJjUl9/IROrYbL1kQCs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
