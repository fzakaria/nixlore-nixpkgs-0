From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iproute2: add Cosipa to maintainers
Date: Mon, 09 Nov 2026 16:51:17 +0000
Message-ID: <585573.patch.8892ca939895@nixpkgs.nixlore.dev>
In-Reply-To: <585573@nixpkgs.nixlore.dev>
References: <585573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585573/commits/8892ca939895c7131fc6535c5854e20b4162e63d
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 2c4e4c0f5720..c6acb58e7259 100644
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
