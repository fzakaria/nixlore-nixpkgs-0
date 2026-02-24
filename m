From: "bodier123" <bodier123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustscan: add bodier123 as maintainer
Date: Tue, 24 Feb 2026 20:01:03 +0000
Message-ID: <493768.patch.08e88a00bd25@nixpkgs.nixlore.dev>
In-Reply-To: <493768@nixpkgs.nixlore.dev>
References: <493768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493768/commits/08e88a00bd253dc85611c6ddf33538c755ec7710
X-GitHub-Login: bodier123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustscan/package.nix b/pkgs/by-name/ru/rustscan/package.nix
index 3147d1c8a79d..477232599625 100644
--- a/pkgs/by-name/ru/rustscan/package.nix
+++ b/pkgs/by-name/ru/rustscan/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/RustScan/RustScan";
     changelog = "https://github.com/RustScan/RustScan/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ bodier123 ];
     mainProgram = "rustscan";
   };
 })
