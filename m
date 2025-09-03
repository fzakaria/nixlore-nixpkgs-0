From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] unnethack: use the license listed in the git repo
Date: Wed, 03 Sep 2025 21:24:37 +0000
Message-ID: <439982.patch.31d61189f5d1@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/31d61189f5d16dce7989d2732d7c4a22b2abe637
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnethack/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index 4250a98d0a3e..5e112d919a4e 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -77,7 +77,11 @@ stdenv.mkDerivation {
     description = "Fork of NetHack";
     mainProgram = "unnethack";
     homepage = "https://unnethack.wordpress.com/";
-    license = "nethack";
+    license = with lib.licenses; [
+      gpl3Only
+      cc-by-sa-30
+      publicDomain
+    ];
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
