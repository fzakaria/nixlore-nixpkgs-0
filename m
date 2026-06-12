From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deark: 1.7.2 -> 1.7.3
Date: Fri, 12 Jun 2026 00:37:13 +0000
Message-ID: <530897.patch.ba27edbb1e16@nixpkgs.nixlore.dev>
In-Reply-To: <530897@nixpkgs.nixlore.dev>
References: <530897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530897/commits/ba27edbb1e16dc810c9a5d61e030f9d1aff50c8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
index c70eb9a2d3b0..50ae862935f2 100644
--- a/pkgs/by-name/de/deark/package.nix
+++ b/pkgs/by-name/de/deark/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "deark";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "jsummers";
     repo = "deark";
     tag = "v${version}";
-    hash = "sha256-FA0O/yJoFByOPEb1UcRWARr2z7CdjWHKa4s8Q4Sl5Zo=";
+    hash = "sha256-iJwYc8ZQSQsLFRfyuzl4JNhPKMrWqXsHiHP+44GvZNQ=";
   };
 
   nativeBuildInputs = [
