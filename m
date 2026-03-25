From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] randomx: 1.2.2 -> 2.0.1
Date: Wed, 25 Mar 2026 13:24:00 +0000
Message-ID: <503371.patch.083a701d08e0@nixpkgs.nixlore.dev>
In-Reply-To: <503371@nixpkgs.nixlore.dev>
References: <503371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503371/commits/083a701d08e05b87604a24744b31289866fdad38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/randomx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/randomx/package.nix b/pkgs/by-name/ra/randomx/package.nix
index 55f5c15d242a..a14786711bcd 100644
--- a/pkgs/by-name/ra/randomx/package.nix
+++ b/pkgs/by-name/ra/randomx/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "randomX";
-  version = "1.2.2";
+  version = "2.0.1";
 
   nativeBuildInputs = [ cmake ];
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tevador";
     repo = "randomX";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-15hRPPEo48SL09gYpGtdpXqsVlOTQuMRn4AoXQJWEMI=";
+    sha256 = "sha256-jyX4+4yXREcJMJLQ9fxThatIbolJzfnamNR0G+SR9oU=";
   };
 
   meta = {
