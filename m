From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: 0.87.0 -> 0.88.0
Date: Sun, 04 Oct 2026 21:02:41 +0000
Message-ID: <570286.patch.80443ee6890a@nixpkgs.nixlore.dev>
In-Reply-To: <570286@nixpkgs.nixlore.dev>
References: <570286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570286/commits/80443ee6890a88b5915bd1276e56460c520fd41d
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index adcd3005eff7..ed443cca1c8e 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "PortfolioPerformance";
-  version = "0.87.0";
+  version = "0.88.0";
 
   src = fetchurl {
     url = "https://github.com/buchen/portfolio/releases/download/${finalAttrs.version}/PortfolioPerformance-${finalAttrs.version}-linux.gtk.x86_64.tar.gz";
-    hash = "sha256-HCgMc8w7rT2vkM1PglsR8CaAOTqpe/KMZg90vC+R55I=";
+    hash = "sha256-F3DZVIijg/O5fl56GzD5/RIiAKFviAeMqkgjlR6a6sI=";
   };
 
   nativeBuildInputs = [
