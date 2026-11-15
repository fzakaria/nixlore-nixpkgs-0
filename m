From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1scc: 4.9.69.0 -> 4.9.109.0
Date: Sun, 15 Nov 2026 06:46:54 +0000
Message-ID: <588489.patch.2482c7418c01@nixpkgs.nixlore.dev>
In-Reply-To: <588489@nixpkgs.nixlore.dev>
References: <588489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588489/commits/2482c7418c0187e1cea1ce45466ed7b338c17c7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn1scc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asn1scc/package.nix b/pkgs/by-name/as/asn1scc/package.nix
index 01ac81dfce24..d88b8854c106 100644
--- a/pkgs/by-name/as/asn1scc/package.nix
+++ b/pkgs/by-name/as/asn1scc/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "asn1scc";
-  version = "4.9.69.0";
+  version = "4.9.109.0";
 
   src = fetchFromGitHub {
     owner = "esa";
     repo = "asn1scc";
     tag = finalAttrs.version;
-    hash = "sha256-TqbxM/BsfNEpep1pIJXOLhYRenXeKsmNX5aRI2AN09o=";
+    hash = "sha256-6zHdQ8DiPr2u5dl1ca9fFqawgsaUYHprgDaJofTWocw=";
   };
 
   nativeBuildInputs = with pkgs; [ jre ];
