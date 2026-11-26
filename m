From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1scc: 4.9.109.0 -> 4.9.170.0
Date: Thu, 26 Nov 2026 19:59:45 +0000
Message-ID: <593807.patch.30718fd76c85@nixpkgs.nixlore.dev>
In-Reply-To: <593807@nixpkgs.nixlore.dev>
References: <593807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593807/commits/30718fd76c85e9b03c9b79d8d060dfafc924ed03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn1scc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asn1scc/package.nix b/pkgs/by-name/as/asn1scc/package.nix
index d88b8854c106..eff6e6f41d28 100644
--- a/pkgs/by-name/as/asn1scc/package.nix
+++ b/pkgs/by-name/as/asn1scc/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "asn1scc";
-  version = "4.9.109.0";
+  version = "4.9.170.0";
 
   src = fetchFromGitHub {
     owner = "esa";
     repo = "asn1scc";
     tag = finalAttrs.version;
-    hash = "sha256-6zHdQ8DiPr2u5dl1ca9fFqawgsaUYHprgDaJofTWocw=";
+    hash = "sha256-fKZt1nBkNj3Imy9LAroHepD+HyAsHcYipe88plvZ6/c=";
   };
 
   nativeBuildInputs = with pkgs; [ jre ];
