From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemacrawler: 17.12.2 -> 17.14.0
Date: Fri, 21 Aug 2026 20:21:11 +0000
Message-ID: <555189.patch.d87ce8e70936@nixpkgs.nixlore.dev>
In-Reply-To: <555189@nixpkgs.nixlore.dev>
References: <555189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555189/commits/d87ce8e70936a750fd4272a09832e4336a13dd96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemacrawler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index 3d95266151d4..7d0e922d9c2e 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemacrawler";
-  version = "17.12.2";
+  version = "17.14.0";
 
   src = fetchzip {
     url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
-    hash = "sha256-njv/jhB9yc761MTH9aTjsQslwkqJUH417VhTYVPbpnk=";
+    hash = "sha256-7wwUCYzM0uBHiPtrrjU//iHxLl9du9WoQKOmr9eKl58=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
