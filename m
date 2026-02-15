From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-guppy: add hythera as maintainer
Date: Sun, 15 Feb 2026 16:30:02 +0000
Message-ID: <490738.patch.ec3b7d3ae1b6@nixpkgs.nixlore.dev>
In-Reply-To: <490738@nixpkgs.nixlore.dev>
References: <490738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490738/commits/ec3b7d3ae1b6b0918d72da34bc148763c508b2ad
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-guppy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
index d899b7329d9c..a5e27574d496 100644
--- a/pkgs/by-name/ca/cargo-guppy/package.nix
+++ b/pkgs/by-name/ca/cargo-guppy/package.nix
@@ -47,6 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     mainProgram = "cargo-guppy";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
