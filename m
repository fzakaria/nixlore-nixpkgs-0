From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpq: switch to upstream tag
Date: Wed, 11 Nov 2026 09:27:42 +0000
Message-ID: <586632.patch.c0e49d8b9ad3@nixpkgs.nixlore.dev>
In-Reply-To: <586632@nixpkgs.nixlore.dev>
References: <586632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586632/commits/c0e49d8b9ad3b6de0b68556a80c8eafe97f7a0a5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa1671d6c7bea5d0e5f4d2b47e262d80837bcf86)
---
 pkgs/servers/sql/postgresql/libpq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 78c428ad6049..cd5eba563dcf 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "postgres";
     repo = "postgres";
     # rev, not tag, on purpose: see generic.nix.
-    rev = "f5c41f6681c910b3f69951bf6fb97c6d74605d25";
+    rev = "refs/tags/REL_18_7";
     hash = "sha256-w4i0GEdrJBn56ZSgn/BsCe3QPAj0wZjl8odggO2cTXI=";
   };
 
