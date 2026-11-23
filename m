From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt: 3.3.7 -> 3.3.8
Date: Mon, 23 Nov 2026 20:05:19 +0000
Message-ID: <592240.patch.250fc22c66b3@nixpkgs.nixlore.dev>
In-Reply-To: <592240@nixpkgs.nixlore.dev>
References: <592240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592240/commits/250fc22c66b39dda274e92ee7b2ce11f788d1261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index 9904ee448ba4..455908be0c5f 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -32,14 +32,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apt";
-  version = "3.3.7";
+  version = "3.3.8";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "apt-team";
     repo = "apt";
     rev = finalAttrs.version;
-    hash = "sha256-F6XXAhbNZGjwLDPdpK1bLQPu6+giCarCJv0FkxXf28o=";
+    hash = "sha256-VgoL87Tfb7klJOqOpmk2maXhHQDZb37wkFKI9W65tck=";
   };
 
   # cycle detection; lib can't be split
