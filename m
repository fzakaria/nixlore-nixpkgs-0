From: "Jonathan Berrisch" <jonathan@berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/we/web-apps/package.nix
Date: Sat, 01 Nov 2025 11:01:38 +0000
Message-ID: <457517.patch.e1ce040902fd@nixpkgs.nixlore.dev>
In-Reply-To: <457517@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517/commits/e1ce040902fd5ed9153241faad70e12ba4dec3b5
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/we/web-apps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
index 69d5fd0740c3..0739d07e02df 100644
--- a/pkgs/by-name/we/web-apps/package.nix
+++ b/pkgs/by-name/we/web-apps/package.nix
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = " Web applications at your fingertips.";
     homepage = "https://github.com/cosmic-utils/web-apps";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ berrij ];
   };
 }
