From: "Silk" <quotestrife@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mignon-icon-theme: sorted packages.nix using treefmt
Date: Fri, 12 Sep 2025 21:48:06 +0000
Message-ID: <442488.patch.0a371d21f67d@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/0a371d21f67df80563adc935107842382c0a7b2a
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mignon-icon-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
index 55ad8be9afee..1132cb87ac85 100644
--- a/pkgs/by-name/mi/mignon-icon-theme/package.nix
+++ b/pkgs/by-name/mi/mignon-icon-theme/package.nix
@@ -67,4 +67,4 @@ stdenvNoCC.mkDerivation (finalAttr: {
     mainProgram = "mignon-icon-theme";
     platforms = lib.platforms.all;
   };
-}) 
+})
