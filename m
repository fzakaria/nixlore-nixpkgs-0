From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: 3.0.5 -> 3.2.0
Date: Mon, 02 Nov 2026 18:52:22 +0000
Message-ID: <582351.patch.4f2175e961dc@nixpkgs.nixlore.dev>
In-Reply-To: <582351@nixpkgs.nixlore.dev>
References: <582351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582351/commits/4f2175e961dcf928a57f9f203958f9bea0f46b09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index eaeb22ec759b..658a86c76cc7 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -62,17 +62,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
-  version = "3.0.5";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QQPi7ex/VwVhyBrgRaJugJog7x3WbatDgD7gdNkmxr0=";
+    hash = "sha256-nQl+zXsO+8hxZ+RLPA+hxEX7FhM2GN22Qb1sTFxvPKk=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-bMLbvofHnGOcydcLJVZJt54sAXLPayNu8hl2zETx8uI=";
+  cargoHash = "sha256-CqcGbfsIMSnCYUwvgC+jXDINJr9zaLHgc8VsOmHT1go=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--use-github-releases" ];
