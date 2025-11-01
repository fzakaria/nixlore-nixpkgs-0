From: "Jonathan Berrisch" <jonathan@berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/we/web-apps/package.nix
Date: Sat, 01 Nov 2025 11:01:39 +0000
Message-ID: <457517.patch.295d5731b093@nixpkgs.nixlore.dev>
In-Reply-To: <457517@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517/commits/295d5731b09307a46c8daf55f2c9e39ab57fc06a
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/we/web-apps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
index 0739d07e02df..8b333820cad8 100644
--- a/pkgs/by-name/we/web-apps/package.nix
+++ b/pkgs/by-name/we/web-apps/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "web-apps";
-    rev = "2.0.1";
+    tag = version;
     hash = "sha256-vWEa6mSK8lhqHRU/Zgi2HUGIs37G7E28AEEWj7TSaPc=";
   };
 
