From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duckmarines: switch from sha256 to hash in desktopItem
Date: Tue, 17 Nov 2026 21:15:04 +0000
Message-ID: <589639.patch.338a64c21294@nixpkgs.nixlore.dev>
In-Reply-To: <589639@nixpkgs.nixlore.dev>
References: <589639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589639/commits/338a64c212949fbeecdf4f547c585dc8f1cc8f63
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckmarines/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index c2cc6eeb37bc..924c8821f5a6 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     exec = "duckmarines";
     icon = fetchurl {
       url = "http://tangramgames.dk/img/thumb/duckmarines.png";
-      sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
+      hash = "sha256-ZQIKjdG37TgcYtNXFu7ylJvTI4vJd39CcIXhxzBf1x8=";
     };
     comment = "Duck-themed action puzzle video game";
     desktopName = "Duck Marines";
