From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-10-29 -> 0-unstable-2026-11-08
Date: Tue, 10 Nov 2026 17:45:42 +0000
Message-ID: <586279.patch.0d339e0b25d6@nixpkgs.nixlore.dev>
In-Reply-To: <586279@nixpkgs.nixlore.dev>
References: <586279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586279/commits/0d339e0b25d66da3f4051289283da2322dce9e1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index a8579d510123..4a365714b446 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "cb4f7dda2fb74332cda0a7712ffc89ea5ded856f";
-    hash = "sha256-JTHGHeY+2Zv4z/TCoaRypHWfcMqqzagyKwxtWRVFzL8=";
+    rev = "1d90ca226f6c53dbc74f290de19dbd1c5ea663dd";
+    hash = "sha256-IUb2UxmNY2n3wzIJ2O0xiEeKIcXcnFPdxKm8EafHfZg=";
   };
 
   installPhase = # bash
