From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-vet: add Nixpkgs CI team as maintainers
Date: Thu, 02 Jul 2026 13:42:59 +0000
Message-ID: <537805.patch.164a955217fe@nixpkgs.nixlore.dev>
In-Reply-To: <537805@nixpkgs.nixlore.dev>
References: <537805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537805/commits/164a955217fe2fc6f7b8adb2cf9d447a4c2d216f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kept explicit non-team maintainers as-is, even though some of them are
also CI team members.
---
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index 69a65f20052d..cd48e79fae2a 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -32,5 +32,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       philiptaron
       willbush
     ];
+    teams = [ lib.teams.ci ];
   };
 })
