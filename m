From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] complgen: add hythera as maintainer
Date: Sat, 03 Jan 2026 20:54:54 +0000
Message-ID: <476702.patch.35aa8c3a616e@nixpkgs.nixlore.dev>
In-Reply-To: <476702@nixpkgs.nixlore.dev>
References: <476702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476702/commits/35aa8c3a616ee30e7fb512a8bccfdb06d6a86bd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8b5e558cbad31459fa2008fbddce442080b8852)
---
 pkgs/by-name/co/complgen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/complgen/package.nix b/pkgs/by-name/co/complgen/package.nix
index 81215578ecb2..4636f94143bc 100644
--- a/pkgs/by-name/co/complgen/package.nix
+++ b/pkgs/by-name/co/complgen/package.nix
@@ -23,6 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/adaszko/complgen";
     license = lib.licenses.asl20;
     mainProgram = "complgen";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
