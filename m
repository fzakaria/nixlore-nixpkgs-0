From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-vet: add Nixpkgs CI team as maintainers
Date: Thu, 02 Jul 2026 17:16:39 +0000
Message-ID: <537879.patch.4819e0467d86@nixpkgs.nixlore.dev>
In-Reply-To: <537879@nixpkgs.nixlore.dev>
References: <537879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537879/commits/4819e0467d86f0873c6c83364d7a5a82be864462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kept explicit non-team maintainers as-is, even though some of them are
also CI team members.

(cherry picked from commit 164a955217fe2fc6f7b8adb2cf9d447a4c2d216f)
---
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index a764d2e627c7..ce4457998d9c 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -31,5 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       philiptaron
       willbush
     ];
+    teams = [ lib.teams.ci ];
   };
 })
