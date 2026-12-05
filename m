From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfpool: 1.8.0 -> 1.9.0
Date: Sat, 05 Dec 2026 22:48:18 +0000
Message-ID: <598124.patch.2ccceb631451@nixpkgs.nixlore.dev>
In-Reply-To: <598124@nixpkgs.nixlore.dev>
References: <598124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598124/commits/2ccceb6314517c7a4e3ebb628b4a273d4b3f94e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfpool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 7e48a4034805..478f51c5d386 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -20,18 +20,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.8.0";
+  version = "1.9.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yBdNqHWsRiXBDAZRidNuP5permUeF75CJQ3N2i3qyeM=";
+    hash = "sha256-SQcEgvs/IOwlFLQ3nu0Dq9DHVZP/4/U8YgBN8RM7Evg=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-vWOq22CB/p+e9odT4keO7paMEDrJSOxZnZp3nF9kdYI=";
+  cargoHash = "sha256-63B2QnKQkGVZO3Yv7Or560osegyg1Ofrw8eQjANgwTA=";
 
   env = {
     RUSTFLAGS = "-Aunused";
