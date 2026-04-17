From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skkDictionaries.assoc: 0-unstable-2024-08-28 -> 0-unstable-2026-04-11
Date: Fri, 17 Apr 2026 15:46:45 +0000
Message-ID: <510951.patch.24bd62ddf7c6@nixpkgs.nixlore.dev>
In-Reply-To: <510951@nixpkgs.nixlore.dev>
References: <510951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510951/commits/24bd62ddf7c6f21a041d607cf53af66e85157233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index ef96d331bdf5..ef4c0a8dd252 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -22,13 +22,13 @@ let
       name = lib.toLower (builtins.replaceStrings [ "." ] [ "_" ] name);
       value = stdenvNoCC.mkDerivation {
         pname = "skk-jisyo-" + lib.toLower name;
-        version = "0-unstable-2024-08-28";
+        version = "0-unstable-2026-04-11";
 
         src = fetchFromGitHub {
           owner = "skk-dev";
           repo = "dict";
-          rev = "4eb91a3bbfef70bde940668ec60f3beae291e971";
-          sha256 = "sha256-sWz85Q6Bu2WoKsckSp5SlcuPUQN2mcq+BHMqNXQ/aho=";
+          rev = "0a164e6b990c5eb5b59eb7d8789f08865dc2f644";
+          sha256 = "sha256-xKMtHB54kVSwwwr+v248ewa7dwuavYVmc6KHrZwSdnM=";
         };
 
         nativeBuildInputs = lib.optionals useUtf8 [ nkf ];
