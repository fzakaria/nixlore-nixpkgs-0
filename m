From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] invidious: set meta.platforms to linux
Date: Wed, 05 Aug 2026 10:10:59 +0000
Message-ID: <549479.patch.436b48e9ad63@nixpkgs.nixlore.dev>
In-Reply-To: <549479@nixpkgs.nixlore.dev>
References: <549479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549479/commits/436b48e9ad634338bd21e94b459fab5d82426b1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b5a79cdd54828be80fc2ac39f6bc939e046dd15)
---
 pkgs/by-name/in/invidious/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index db16aec1b94a..0ee9467420dc 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -144,5 +144,6 @@ crystal.buildCrystalPackage rec {
       _999eagle
       GaetanLepage
     ];
+    platforms = lib.platforms.linux;
   };
 }
