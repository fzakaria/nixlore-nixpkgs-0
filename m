From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: remove giomf from maintainer
Date: Mon, 28 Sep 2026 19:44:33 +0000
Message-ID: <567992.patch.b18681f9e58b@nixpkgs.nixlore.dev>
In-Reply-To: <567992@nixpkgs.nixlore.dev>
References: <567992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567992/commits/b18681f9e58bb7a3c906f5a5993e33f4f8621de4
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index b93e4c4d5d77..d264e3992346 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -40,7 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "stalwart-cli";
     maintainers = with lib.maintainers; [
-      giomf
       debtquity
     ];
   };
