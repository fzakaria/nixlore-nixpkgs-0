From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixpkgs-vet: rm unused argument
Date: Sun, 10 May 2026 20:51:19 +0000
Message-ID: <518844.patch.1ba0f989615c@nixpkgs.nixlore.dev>
In-Reply-To: <518844@nixpkgs.nixlore.dev>
References: <518844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518844/commits/1ba0f989615c0d2d6d18a7bffbf2ecacb536a413
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index 290ce53852e9..a764d2e627c7 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -1,7 +1,6 @@
 {
   fetchFromGitHub,
   lib,
-  nix,
   nix-update-script,
   rustPlatform,
 }:
