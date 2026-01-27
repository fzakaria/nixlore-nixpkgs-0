From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turbo-unwrapped: add hythera as maintainer
Date: Tue, 27 Jan 2026 17:33:54 +0000
Message-ID: <484451.patch.002af7be1790@nixpkgs.nixlore.dev>
In-Reply-To: <484451@nixpkgs.nixlore.dev>
References: <484451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484451/commits/002af7be1790797b05d535d19afb5a50fb0d50c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 979ae0b9c2290d49790580b8fe20409293b07452)
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index e0c20f492566..4570c70fb5fa 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       dlip
       getchoo
+      hythera
     ];
     mainProgram = "turbo";
   };
