From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-vet: add mdaniels5757 as co-maintainer
Date: Mon, 16 Mar 2026 23:41:15 +0000
Message-ID: <500554.patch.c19358e74d91@nixpkgs.nixlore.dev>
In-Reply-To: <500554@nixpkgs.nixlore.dev>
References: <500554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500554/commits/c19358e74d91763b9ae00b02f3ac44781644f628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3a03d39d2f8ada8d482f1b3d7ee4fea8591fbab)
---
 pkgs/by-name/ni/nixpkgs-vet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixpkgs-vet/package.nix b/pkgs/by-name/ni/nixpkgs-vet/package.nix
index b86de7fa4578..008784db740f 100644
--- a/pkgs/by-name/ni/nixpkgs-vet/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-vet/package.nix
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "nixpkgs-vet";
     maintainers = with lib.maintainers; [
+      mdaniels5757
       philiptaron
       willbush
     ];
