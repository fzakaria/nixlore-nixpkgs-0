From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.material-you-utilities: 2.2.1 -> 2.2.2
Date: Thu, 03 Dec 2026 04:10:09 +0000
Message-ID: <596908.patch.bce8bb851d04@nixpkgs.nixlore.dev>
In-Reply-To: <596908@nixpkgs.nixlore.dev>
References: <596908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596908/commits/bce8bb851d040d87fa335e3ac5fdb1c0458b9b1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../material-you-utilities/package.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
index ecc094c13ee5..4745ff579aad 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "material-you-utilities";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "material-you-utilities";
     tag = version;
-    hash = "sha256-i5N90JXrQzYIZQxZrPL0QO9OraQNeTlo8VG8JbJo2vc=";
+    hash = "sha256-KZGe1hAcAXJKe6ClnBKmgv7AFjI3ZGVGpoD/QJk17IM=";
   };
 
-  npmDepsHash = "sha256-48tOXi9cRxXjUbQ+RI5LXvjI4wgE/+wGl3KbfR70+CE=";
+  npmDepsHash = "sha256-gWMem4zntxHSZWWuP/SDPMzeiLYwpKR9VgFeslufcYM=";
 
   installPhase = ''
     runHook preInstall
