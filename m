From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2026-05-27 -> 1.8.1-unstable-2026-07-06
Date: Wed, 08 Jul 2026 11:06:56 +0000
Message-ID: <539564.patch.2d08b3ad7a17@nixpkgs.nixlore.dev>
In-Reply-To: <539564@nixpkgs.nixlore.dev>
References: <539564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539564/commits/2d08b3ad7a17d60fcc62bfc68e61c1c2430069eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index 13d4858ccc86..039ef7e2e0fb 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2026-05-27";
+    version = "1.8.1-unstable-2026-07-06";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "d6151874ecf202cbb401a671a90b15d0fab92fa9";
-      hash = "sha256-t19AjQzjkpteqwfRVI/tM5wCVNeFceWPHjq0UtdevXg=";
+      rev = "160cbb40a3828e47bc977b6f7d5499d1f1cf56e5";
+      hash = "sha256-q08QuyWGYqLLz77JXlkJetrYMVQwQVUgjIXz9J4Y9VA=";
     };
 
     dontVersionCheck = true;
