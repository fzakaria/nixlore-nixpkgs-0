From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iodine: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:34 +0000
Message-ID: <598955.patch.04a4a3e982a3@nixpkgs.nixlore.dev>
In-Reply-To: <598955@nixpkgs.nixlore.dev>
References: <598955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598955/commits/04a4a3e982a3c3bdfabcca53687cc0338b13fc56
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/io/iodine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 081c65318655..621dd7cb0006 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to tunnel IPv4 data through a DNS server";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
