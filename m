From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1scc: 4.9.170.0 -> 4.9.193.0
Date: Sun, 06 Dec 2026 21:52:25 +0000
Message-ID: <598479.patch.95becba5906e@nixpkgs.nixlore.dev>
In-Reply-To: <598479@nixpkgs.nixlore.dev>
References: <598479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598479/commits/95becba5906ead7da8dcc2c54bc4aab62239f24d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn1scc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asn1scc/package.nix b/pkgs/by-name/as/asn1scc/package.nix
index eff6e6f41d28..da3d11073a41 100644
--- a/pkgs/by-name/as/asn1scc/package.nix
+++ b/pkgs/by-name/as/asn1scc/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "asn1scc";
-  version = "4.9.170.0";
+  version = "4.9.193.0";
 
   src = fetchFromGitHub {
     owner = "esa";
     repo = "asn1scc";
     tag = finalAttrs.version;
-    hash = "sha256-fKZt1nBkNj3Imy9LAroHepD+HyAsHcYipe88plvZ6/c=";
+    hash = "sha256-czIwSCdUkySDy+asyNi4jErfrpitDjLS84FIQARh1PE=";
   };
 
   nativeBuildInputs = with pkgs; [ jre ];
