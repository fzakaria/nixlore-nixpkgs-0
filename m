From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] servo: add ngi team as maintainers
Date: Wed, 22 Oct 2025 23:33:15 +0000
Message-ID: <454712.patch.2c2dfa411028@nixpkgs.nixlore.dev>
In-Reply-To: <454712@nixpkgs.nixlore.dev>
References: <454712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454712/commits/2c2dfa4110282f95da7789a6ec23e402ab6bf1c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added with the expectation that they'll earn that role through regular
updates, reviews and responding to issues.

(cherry picked from commit bd66b2590a62c05c3429ce6705d65fd5beed6c9c)
---
 pkgs/by-name/se/servo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 4350e78cd85e..8927d7eb8dfe 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -189,6 +189,7 @@ rustPlatform.buildRustPackage {
       hexa
       supinie
     ];
+    teams = with lib.teams; [ ngi ];
     mainProgram = "servo";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
