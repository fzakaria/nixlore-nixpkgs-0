From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] exonerate: use https for sources
Date: Wed, 04 Mar 2026 13:14:57 +0000
Message-ID: <496560.patch.2f000f3fd465@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/2f000f3fd4659cbe25ca855a9e6f33cf3e5151a6
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ex/exonerate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exonerate/package.nix b/pkgs/by-name/ex/exonerate/package.nix
index 0c629edf12d9..3c8668e26574 100644
--- a/pkgs/by-name/ex/exonerate/package.nix
+++ b/pkgs/by-name/ex/exonerate/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "exonerate";
 
   src = fetchurl {
-    url = "http://ftp.ebi.ac.uk/pub/software/vertebrategenomics/exonerate/exonerate-${finalAttrs.version}.tar.gz";
+    url = "https://ftp.ebi.ac.uk/pub/software/vertebrategenomics/exonerate/exonerate-${finalAttrs.version}.tar.gz";
     sha256 = "0hj0m9xygiqsdxvbg79wq579kbrx1mdrabi2bzqz2zn9qwfjcjgq";
   };
 
