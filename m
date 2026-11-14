From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iproute2: add Cosipa to maintainers
Date: Sat, 14 Nov 2026 11:27:58 +0000
Message-ID: <588090.patch.e2d961cb2dc3@nixpkgs.nixlore.dev>
In-Reply-To: <588090@nixpkgs.nixlore.dev>
References: <588090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588090/commits/e2d961cb2dc3ccce3a7149bb13ac28a8106709f2
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 4af83097e105..3f854ed288ee 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       fpletz
+      Cosipa
     ];
   };
 })
