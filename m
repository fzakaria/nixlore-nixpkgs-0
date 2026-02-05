From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-01-29 -> 11.7-unstable-2026-02-05
Date: Thu, 05 Feb 2026 22:49:43 +0000
Message-ID: <487453.patch.555e0fa8ffce@nixpkgs.nixlore.dev>
In-Reply-To: <487453@nixpkgs.nixlore.dev>
References: <487453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487453/commits/555e0fa8ffceef66833847a1aede65b466e380dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index b2363341fe81..fc93ba4eaf1d 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-01-29";
+  version = "11.7-unstable-2026-02-05";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "a678284efb835ff74b5ef31f515f6ee0803c7bdd";
-    hash = "sha256-zDzIhbko8FbGUnQSs6H2A9ryu/MOo1GTFLplhPH6QRU=";
+    rev = "19e0128d82ac4d11d1ff0352d8c2dfd87e91effd";
+    hash = "sha256-CRp/Q9OngkGytuNGqgx2T/ASUSAbil+O9UZa0S+NwDA=";
   };
 
   buildInputs =
