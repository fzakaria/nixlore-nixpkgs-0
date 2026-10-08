From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] rmenu: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:09 +0000
Message-ID: <571730.patch.6147a2362fa3@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/6147a2362fa3905e8c85bc13916cd4c3f0c4cf70
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmenu/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
index 3766f3506008..da039707689a 100644
--- a/pkgs/by-name/rm/rmenu/package.nix
+++ b/pkgs/by-name/rm/rmenu/package.nix
@@ -40,8 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
-  strictDeps = true;
-
   cargoHash = "sha256-FIlFy3/Hih40My5fTykYjvaQEmnB3ZC5vX3lfKdW9Gk=";
 
   postInstall = ''
