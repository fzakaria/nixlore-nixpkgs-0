From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cargo-codspeed: reorder meta attributes
Date: Fri, 02 Jan 2026 11:37:43 +0000
Message-ID: <476212.patch.29656ac6c520@nixpkgs.nixlore.dev>
In-Reply-To: <476212@nixpkgs.nixlore.dev>
References: <476212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476212/commits/29656ac6c5207e12e060f6114aac29c7ce63d531
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-codspeed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
index 0b7cdc0adac1..4d18d5a28d12 100644
--- a/pkgs/by-name/ca/cargo-codspeed/package.nix
+++ b/pkgs/by-name/ca/cargo-codspeed/package.nix
@@ -53,14 +53,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/CodSpeedHQ/codspeed-rust/releases/tag/${finalAttrs.src.rev}";
     description = "Cargo extension to build & run your codspeed benchmarks";
     homepage = "https://github.com/CodSpeedHQ/codspeed-rust";
-    changelog = "https://github.com/CodSpeedHQ/codspeed-rust/releases/tag/${src.rev}";
     license = with lib.licenses; [
       mit
       asl20
     ];
-    maintainers = [ ];
     mainProgram = "cargo-codspeed";
+    maintainers = [ ];
   };
 })
