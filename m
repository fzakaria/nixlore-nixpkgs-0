From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] tests.home-assistant-components: shorten attrset name
Date: Sat, 11 Apr 2026 23:14:54 +0000
Message-ID: <509124.patch.62148d3046df@nixpkgs.nixlore.dev>
In-Reply-To: <509124@nixpkgs.nixlore.dev>
References: <509124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509124/commits/62148d3046df2fe29b7a47e8d0d7ac867a8ec8e4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from tests-home-assistant-component-tests.
---
 pkgs/test/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 27bd1bb34d04..9815aad94992 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -266,5 +266,5 @@ in
     callPackages ../build-support/prefer-remote-fetch/tests.nix { }
   );
 
-  home-assistant-component-tests = recurseIntoAttrs pkgs.home-assistant.tests.components;
+  home-assistant-components = recurseIntoAttrs pkgs.home-assistant.tests.components;
 }
