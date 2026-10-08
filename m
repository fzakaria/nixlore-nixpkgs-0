From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] autopen: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:00 +0000
Message-ID: <571730.patch.41e8e9815ca1@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/41e8e9815ca1070de7fa4ffe9d6f7c0302083226
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/au/autopen/package.nix b/pkgs/by-name/au/autopen/package.nix
index 09b03b96f3e9..e8a88b80396b 100644
--- a/pkgs/by-name/au/autopen/package.nix
+++ b/pkgs/by-name/au/autopen/package.nix
@@ -28,8 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [ "--max-fail=all" ];
 
-  strictDeps = true;
-
   __structuredAttrs = true;
 
   passthru = {
