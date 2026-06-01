From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] ty: add ddogfoodd to maintainers
Date: Mon, 01 Jun 2026 16:27:40 +0000
Message-ID: <526774.patch.61542c96d144@nixpkgs.nixlore.dev>
In-Reply-To: <526774@nixpkgs.nixlore.dev>
References: <526774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526774/commits/61542c96d144e59669ec2c909bc08ed308bb4a38
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/ty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 6433db1b5d0d..8b1c65bf1be6 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -101,6 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "ty";
     maintainers = with lib.maintainers; [
       bengsparks
+      ddogfoodd
       figsoda
       GaetanLepage
     ];
