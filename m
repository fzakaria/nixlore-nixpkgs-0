From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatgpt: add mdaniels5757 as maintainer
Date: Wed, 12 Aug 2026 02:09:02 +0000
Message-ID: <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713/commits/5bd179da8ae6d0a33cb6fdbd9c9aadbfc21e92f8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 58caba99c55e..eb068b2575ef 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -268,6 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       wattmto
       moraxyc
+      mdaniels5757
     ];
     broken = stdenv.hostPlatform.isMusl;
     platforms = lib.attrNames finalAttrs.passthru.sources;
