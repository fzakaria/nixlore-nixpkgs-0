From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-history: 1.0.32 -> 1.0.33
Date: Wed, 30 Sep 2026 10:22:16 +0000
Message-ID: <568571.patch.db061b3f2934@nixpkgs.nixlore.dev>
In-Reply-To: <568571@nixpkgs.nixlore.dev>
References: <568571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568571/commits/db061b3f29349cc83935437334212b633393eba8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star-history/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index fc3c097a8735..f02a9416ae34 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -8,14 +8,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "star-history";
-  version = "1.0.32";
+  version = "1.0.33";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JilIVnxSXEK525TK+mHal+37G7PYcaQogVC2ozYeLY4=";
+    hash = "sha256-pjUZApvjOUrX1ii07RmGI8rj8BkGHwQj2muQWPhG8k4=";
   };
 
-  cargoHash = "sha256-9qKdn3q4d4N36+jng4ZKfazcxR9iMOh1PeUNYfZz8pg=";
+  cargoHash = "sha256-vSmXI/8LKu9o7O2NJChsK0Y+sy5n68/Y59tzeKJYu7c=";
 
   nativeBuildInputs = [ pkg-config ];
 
