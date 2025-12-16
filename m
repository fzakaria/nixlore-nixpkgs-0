From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scraper: adopt
Date: Tue, 16 Dec 2025 11:06:54 +0000
Message-ID: <471323.patch.9c2f89c752b7@nixpkgs.nixlore.dev>
In-Reply-To: <471323@nixpkgs.nixlore.dev>
References: <471323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471323/commits/9c2f89c752b7e692c9121ac1a152685b86d4b1fc
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scraper/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scraper/package.nix b/pkgs/by-name/sc/scraper/package.nix
index 79c41b79aeec..1e804244ecbf 100644
--- a/pkgs/by-name/sc/scraper/package.nix
+++ b/pkgs/by-name/sc/scraper/package.nix
@@ -41,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/rust-scraper/scraper";
     changelog = "https://github.com/rust-scraper/scraper/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
   };
 })
