From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodejs: remove passthrough nodePackages set
Date: Tue, 03 Mar 2026 22:28:41 +0000
Message-ID: <496365.patch.989eb19a595e@nixpkgs.nixlore.dev>
In-Reply-To: <496365@nixpkgs.nixlore.dev>
References: <496365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496365/commits/989eb19a595e4d3b866687618e3a3600a608c6f4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delete this since nodePackages is getting removed.
---
 pkgs/development/web/nodejs/nodejs.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 09df27d56b1e..98ee9e560211 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -349,10 +349,6 @@ let
 
       passthru.interpreterName = "nodejs";
 
-      passthru.pkgs = callPackage ../../node-packages/default.nix {
-        nodejs = self;
-      };
-
       setupHook = ./setup-hook.sh;
 
       pos = builtins.unsafeGetAttrPos "version" args;
