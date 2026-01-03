From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] complgen: add hythera as maintainer
Date: Sat, 03 Jan 2026 18:35:52 +0000
Message-ID: <476670.patch.e8b5e558cbad@nixpkgs.nixlore.dev>
In-Reply-To: <476670@nixpkgs.nixlore.dev>
References: <476670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476670/commits/e8b5e558cbad31459fa2008fbddce442080b8852
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/complgen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/complgen/package.nix b/pkgs/by-name/co/complgen/package.nix
index 3b1dd05b749f..650bfc458f9d 100644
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
