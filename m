From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed: 2025.12.14 -> 2026.07.15
Date: Mon, 23 Feb 2026 10:07:49 +0000
Message-ID: <493264.patch.e2f8b021bd32@nixpkgs.nixlore.dev>
In-Reply-To: <493264@nixpkgs.nixlore.dev>
References: <493264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493264/commits/e2f8b021bd3208a53dd124f5a3527e34af2451a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
index c5cb47409e1e..70287cde33f8 100644
--- a/pkgs/by-name/xe/xed/package.nix
+++ b/pkgs/by-name/xe/xed/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed";
-  version = "2025.12.14";
+  version = "2026.07.15";
 
   src = fetchFromGitHub {
     owner = "intelxed";
     repo = "xed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-af0PYWMFLCrDyX7lkyhH1t5obYm9VTIyMtV2BwHhIBo=";
+    hash = "sha256-YpBDSkRKgL7KNpN9fLTiho4T6ntTV/4iK9EvXYckqvA=";
   };
 
   postPatch = ''
