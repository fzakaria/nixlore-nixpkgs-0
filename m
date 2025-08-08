From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/matrix-conduit: improve documentation
Date: Fri, 08 Aug 2025 13:27:21 +0000
Message-ID: <432008.patch.72c53ee013dd@nixpkgs.nixlore.dev>
In-Reply-To: <432008@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008/commits/72c53ee013dd93f455a9e2a0511ee54d547f3474
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/matrix/conduit.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 3e8bb1e9d396..8cce1db5c9d0 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -34,11 +34,11 @@ in
       default = null;
       example = "/run/secrets/matrix-conduit.env";
       description = ''
-        Path to file containing sensitive environment variables.
+        Path to a file containing sensitive environment as described in {manpage}`systemd.exec(5).
         Some variables that can be considered secrets are:
 
         - CONDUIT_JWT_SECRET:
-          The secret used in the JWT to enable JWT login without it a 400 error will be returned
+          The secret used to enable JWT login. Without it a 400 error will be returned.
 
         - CONDUIT_TURN_SECRET:
           The TURN secret
@@ -131,7 +131,7 @@ in
         <https://docs.conduit.rs/configuration.html>
         for details on supported values.
         Note that database_path can not be edited because the service's reliance on systemd StateDir.
-        For secrets use secretFile option instead.
+        For secrets use the `secretFile` option instead.
       '';
     };
   };
