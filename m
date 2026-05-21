From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartan: 0.3.0-unstable-2025-01-07 -> 0.3.0-unstable-2025-11-09
Date: Thu, 21 May 2026 11:44:58 +0000
Message-ID: <522629.patch.fbc4d3f84b3b@nixpkgs.nixlore.dev>
In-Reply-To: <522629@nixpkgs.nixlore.dev>
References: <522629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522629/commits/fbc4d3f84b3b1fde312e795fc8ffe02d4e2292a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tartan/package.nix b/pkgs/by-name/ta/tartan/package.nix
index dbe20491888a..81948eebca35 100644
--- a/pkgs/by-name/ta/tartan/package.nix
+++ b/pkgs/by-name/ta/tartan/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "tartan";
-  version = "0.3.0-unstable-2025-01-07";
+  version = "0.3.0-unstable-2025-11-09";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "tartan";
     repo = "tartan";
-    rev = "983aaf238946ced55da8824c1170a254992d9717";
-    hash = "sha256-4w9cAs6kA+RAmi2CC+5CHB1UWC+7zkBqvZlHAdgENu4=";
+    rev = "59cda5f8cabd478154c1ee1742e28e9b0177b8f1";
+    hash = "sha256-hbKoNcecziRbhE35sGrNpJC+TCZY/bQ+TqRFGUERTBo=";
   };
 
   nativeBuildInputs = [
