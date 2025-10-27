From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] systems/examples: remove x86_64-unknown-redox
Date: Mon, 27 Oct 2025 08:49:47 +0000
Message-ID: <456138.patch.4949737a386f@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138/commits/4949737a386f5d88d3525807384f87a5e3a26772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relibc itself has been removed in 2024 already.
---
 lib/systems/examples.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 47c3cf0c9558..d05c05910523 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -302,15 +302,6 @@ rec {
     libc = "newlib";
   };
 
-  #
-  # Redox
-  #
-
-  x86_64-unknown-redox = {
-    config = "x86_64-unknown-redox";
-    libc = "relibc";
-  };
-
   #
   # Darwin
   #
