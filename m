From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpls: 0.24.0 -> 0.24.1
Date: Wed, 09 Dec 2026 11:43:25 +0000
Message-ID: <599793.patch.d2e4e29e4647@nixpkgs.nixlore.dev>
In-Reply-To: <599793@nixpkgs.nixlore.dev>
References: <599793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599793/commits/d2e4e29e464777197ee98d60a9f28c215e288125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpls/package.nix b/pkgs/by-name/mp/mpls/package.nix
index 2ff779ef44cc..9003a7a09212 100644
--- a/pkgs/by-name/mp/mpls/package.nix
+++ b/pkgs/by-name/mp/mpls/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mpls";
-  version = "0.24.0";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "mhersson";
     repo = "mpls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U6e5pV5qW+ECi41JF3rqTxVIKsMT++t8DLk1uJYsf0A=";
+    hash = "sha256-pFz0vncSrrjnl0L9UXfd0gMAvqMICPytzPPpCQBz+tA=";
   };
 
-  vendorHash = "sha256-frAPn093fzsKuGeRwyTYkA7c97VI6pcnbC0eHomKhqc=";
+  vendorHash = "sha256-VOCs9FVVQIv9ukINFBZ3GYpOwFOpbzOAdP1a/g7Vj+U=";
 
   ldflags = [
     "-s"
