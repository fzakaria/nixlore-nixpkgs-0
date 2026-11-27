From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owntone: 29.3 -> 29.4
Date: Fri, 27 Nov 2026 10:56:21 +0000
Message-ID: <594060.patch.71f509a00618@nixpkgs.nixlore.dev>
In-Reply-To: <594060@nixpkgs.nixlore.dev>
References: <594060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594060/commits/71f509a00618763c238daf28a6edd2df668e312d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
index c369553262e3..0a1d00e7434e 100644
--- a/pkgs/by-name/ow/owntone/package.nix
+++ b/pkgs/by-name/ow/owntone/package.nix
@@ -37,14 +37,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "29.3";
+  version = "29.4";
   pname = "owntone";
 
   src = fetchFromGitHub {
     owner = "owntone";
     repo = "owntone-server";
     tag = finalAttrs.version;
-    hash = "sha256-a7OpRQBzeOcZEINRxWvOlbmKCXFBtQTk9nMJAUkCqgM=";
+    hash = "sha256-I1CNyWjLRTuVQcIBvRkg/dg4VhPeNkp9B/Fq3KnqcNs=";
   };
 
   nativeBuildInputs = [
