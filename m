From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] texlivePackages: add xworld21 to maintainers
Date: Sun, 17 May 2026 12:37:37 +0000
Message-ID: <521244.patch.47bfc7a8cf45@nixpkgs.nixlore.dev>
In-Reply-To: <521244@nixpkgs.nixlore.dev>
References: <521244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521244/commits/47bfc7a8cf45cd7575bf4ea0f8fb128b75e83249
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index bda645c350b7..fec166c9af8e 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -76,6 +76,7 @@ let
     # without any appreciable benefit (as the combined packages already
     # cause them all to be built and cached anyway).
     hydraPlatforms = [ ];
+    maintainers = with lib.maintainers; [ xworld21 ];
   }
   // lib.optionalAttrs (args ? shortdesc) {
     description = args.shortdesc;
