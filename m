From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: 4.0.0-unstable-2025-09-18 -> 4.0.0-unstable-2026-02-06
Date: Tue, 10 Feb 2026 23:19:17 +0000
Message-ID: <489244.patch.41c1076c6d0a@nixpkgs.nixlore.dev>
In-Reply-To: <489244@nixpkgs.nixlore.dev>
References: <489244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489244/commits/41c1076c6d0abd4ec8e62874012b6259d1480721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index 82e386526128..bb736cfbf9a0 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "4.0.0-unstable-2025-09-18";
+  version = "4.0.0-unstable-2026-02-06";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "bb04090f930e272697f2a1f0d7b352d92dfeee43";
-    hash = "sha256-aFKG8U4OBqh2hoHYm1n/L4bK7wWPs6o0rYVhNC7QEpI=";
+    rev = "310de998d61fc253a6df21e708a54c1d18338cab";
+    hash = "sha256-ALnp0WxWjSthibSxkLfYSVbQyI4btj4hayAUNxLAwu4=";
     sparseCheckout = [ "variablefont" ];
   };
 
