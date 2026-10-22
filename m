From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iodine: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 09:34:27 +0000
Message-ID: <577257.patch.9cb1e00bba81@nixpkgs.nixlore.dev>
In-Reply-To: <577257@nixpkgs.nixlore.dev>
References: <577257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577257/commits/9cb1e00bba816192706d32d9526dbc99da01b27f
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iodine has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/io/iodine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 081c65318655..ea5c4ca1659a 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to tunnel IPv4 data through a DNS server";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 })
