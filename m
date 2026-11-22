From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-11-08 -> 0-unstable-2026-11-14
Date: Sun, 22 Nov 2026 23:36:59 +0000
Message-ID: <591906.patch.7f26eafb07a2@nixpkgs.nixlore.dev>
In-Reply-To: <591906@nixpkgs.nixlore.dev>
References: <591906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591906/commits/7f26eafb07a28c5de405d406ee4dd568798323b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index 4a365714b446..57949388ba70 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-14";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "1d90ca226f6c53dbc74f290de19dbd1c5ea663dd";
-    hash = "sha256-IUb2UxmNY2n3wzIJ2O0xiEeKIcXcnFPdxKm8EafHfZg=";
+    rev = "0cf3d63c61d07a84834c031bad4ef8ac39b322d0";
+    hash = "sha256-vi9JMdSN3vdkHwVowTsJ1EEvYcaH92cb/VM47m8kRfY=";
   };
 
   installPhase = # bash
