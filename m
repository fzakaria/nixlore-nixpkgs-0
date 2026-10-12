From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromForgejo
Date: Mon, 12 Oct 2026 00:13:11 +0000
Message-ID: <573020.patch.2e026e1c8de8@nixpkgs.nixlore.dev>
In-Reply-To: <573020@nixpkgs.nixlore.dev>
References: <573020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573020/commits/2e026e1c8de832ffaacaea7166903e84e9c40b3e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: nixos/nixpkgs#325892
---
 pkgs/by-name/pl/pleroma/package.nix                     | 4 ++--
 pkgs/development/python-modules/opensimplex/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 5c7bc838f78b..9872b6d1f24b 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -26,7 +26,7 @@ beamPackages.mixRelease rec {
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-5BFzV2alNDjO/bS08+V4idzFaXQLr+4pNlLLXayBqIE=";
+    hash = "sha256-5BFzV2alNDjO/bS08+V4idzFaXQLr+4pNlLLXayBqIE=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -77,7 +77,7 @@ beamPackages.mixRelease rec {
           owner = "pleroma/elixir-libraries";
           repo = "elixir-captcha";
           rev = "e7b7cc34cc16b383461b966484c297e4ec9aeef6";
-          sha256 = "sha256-gcsZ8BzmKfSeX2QsWDxQd34nKxIM0eJKBAaxxYyFSlg=";
+          hash = "sha256-gcsZ8BzmKfSeX2QsWDxQd34nKxIM0eJKBAaxxYyFSlg=";
         };
         beamDeps = [ ];
       };
diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
index 19d75b72c789..05406fe0cee5 100644
--- a/pkgs/development/python-modules/opensimplex/default.nix
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     repo = "opensimplex";
     rev = "v${finalAttrs.version}";
     forceFetchGit = true;
-    sha256 = "sha256-pM/vazhFfMip4G31Zj6jv02lEGVYymYCpCVz6sGBwVw=";
+    hash = "sha256-pM/vazhFfMip4G31Zj6jv02lEGVYymYCpCVz6sGBwVw=";
   };
 
   build-system = [ setuptools ];
