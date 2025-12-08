From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-core: 0.16.2 -> 0.16.3
Date: Mon, 08 Dec 2025 02:55:19 +0000
Message-ID: <468859.patch.d9823c0311f2@nixpkgs.nixlore.dev>
In-Reply-To: <468859@nixpkgs.nixlore.dev>
References: <468859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468859/commits/d9823c0311f25f9906db6928656e2613295ac0de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index 10e99f0c29d8..512b855e1893 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -21,17 +21,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voicevox-core";
-  version = "0.16.2";
+  version = "0.16.3";
   modelVersion = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "VOICEVOX";
     repo = "voicevox_core";
     tag = finalAttrs.version;
-    hash = "sha256-aRy9x6IzFDwL4HjhCW705LpkZ13/SJ25h45XbbXciy0=";
+    hash = "sha256-QB9dfAWRzxKXg6qODURGeChWKwUO87a0jmsttN+Rjfo=";
   };
 
-  cargoHash = "sha256-8udiXUZGn3ZT7RvmZd/F5tLsCKi5QLPG3pzv7LFyLvQ=";
+  cargoHash = "sha256-Gqskvfvw0KqvHVVEMRFcKb5ZnqzbtvxZnmW5RcI1BWY=";
 
   postPatch = ''
     cp -r --no-preserve=all ${openjtalk-src} ./openjtalk
