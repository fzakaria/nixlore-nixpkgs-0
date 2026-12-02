From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-themes.material-you-theme: 5.0.15 -> 5.0.16
Date: Wed, 02 Dec 2026 04:18:37 +0000
Message-ID: <596418.patch.b99144bf4074@nixpkgs.nixlore.dev>
In-Reply-To: <596418@nixpkgs.nixlore.dev>
References: <596418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596418/commits/b99144bf407425cf72b94dccafa3fe9d704ca05b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/themes/material-you-theme/package.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/themes/material-you-theme/package.nix
index 022a09e34e6a..61a3acbd4523 100644
--- a/pkgs/servers/home-assistant/themes/material-you-theme/package.nix
+++ b/pkgs/servers/home-assistant/themes/material-you-theme/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "material-you-theme";
-  version = "5.0.15";
+  version = "5.0.16";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "material-you-theme";
     tag = version;
-    hash = "sha256-QH6g5CArk1hO5u7WVDd0JtKUAH96OpoQd44qJtO9MEQ=";
+    hash = "sha256-AhAmTRcVHn9hEn4w9Px5LJ4xznDEfmutmjZ53gdPkI0=";
   };
 
-  npmDepsHash = "sha256-Cl+F9lJX9vVlwHoRkbzcRLeUAEtaRbjhcMJp7euZmTg=";
+  npmDepsHash = "sha256-oLdiM8fBCXOrRgTfBiL1vr0a75G91KKdOUo8OMAd9cY=";
 
   installPhase = ''
     runHook preInstall
