From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-vet: add mdaniels5757 as co-maintainer
Date: Mon, 16 Mar 2026 23:22:25 +0000
Message-ID: <500550.patch.a3a03d39d2f8@nixpkgs.nixlore.dev>
In-Reply-To: <500550@nixpkgs.nixlore.dev>
References: <500550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500550/commits/a3a03d39d2f8ada8d482f1b3d7ee4fea8591fbab
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
