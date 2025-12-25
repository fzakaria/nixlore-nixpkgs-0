From: "Leon Connor Holm" <leonconnorholm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: 1.33.0 -> 1.33.3
Date: Thu, 25 Dec 2025 12:40:43 +0000
Message-ID: <474091.patch.f9e2d83d54c9@nixpkgs.nixlore.dev>
In-Reply-To: <474091@nixpkgs.nixlore.dev>
References: <474091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474091/commits/f9e2d83d54c9fa1a8e7184718cbfdc8305fda4e3
X-GitHub-Login: themiserymaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index 2df6654df9c5..e1d872ae1556 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-pass";
-  version = "1.33.0";
+  version = "1.33.3";
 
   src = fetchurl {
     url = "https://proton.me/download/pass/linux/x64/proton-pass_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-ELA+YV+abjQWhb1EcGe4Of06dw6bsREMoE0EGNa+rKg=";
+    hash = "sha256-1e/on++1IdJ1jZ7cxu5CxTmFzf0HtEpvoxl5ZweIiNk=";
   };
 
   dontConfigure = true;
