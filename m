From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.5.3 -> 0.6.1
Date: Wed, 07 Oct 2026 18:13:06 +0000
Message-ID: <571452.patch.140f9907a77b@nixpkgs.nixlore.dev>
In-Reply-To: <571452@nixpkgs.nixlore.dev>
References: <571452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571452/commits/140f9907a77bb6d472a824bd578d3f4106dca744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f7b67dbe05994ff41477edf06ae5972213bfcfb)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 36de1a77f914..1d7f3d98032a 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.5.3";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kLcUIFMDJHuCA0rn3l5a3h/E6TUwNWA5mWRADCDB1cw=";
+    hash = "sha256-P1Ti5wVsznddZ2ZdkidRKAdKkPAUXSbsQp7DyFBa9Co=";
   };
 
   postPatch = ''
