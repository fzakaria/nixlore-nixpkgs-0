From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/tests: remove garage_1 test
Date: Mon, 02 Nov 2026 00:03:20 +0000
Message-ID: <582016.patch.0a725ba95f4a@nixpkgs.nixlore.dev>
In-Reply-To: <582016@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016/commits/0a725ba95f4aebcc05f9d1cfabc3b0d93d8b3bee
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

garage_1 will be marked as EoL and the test therefore will no longer run.
---
 nixos/tests/all-tests.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2a8a0124cfad..24706e550423 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -724,10 +724,6 @@ in
   ft2-clone = runTest ./ft2-clone.nix;
   galene = discoverTests (import ./galene.nix { inherit runTest; });
   gancio = runTest ./gancio.nix;
-  garage_1 = import ./garage {
-    inherit runTest;
-    package = pkgsLinux.garage_1;
-  };
   garage_2 = import ./garage {
     inherit runTest;
     package = pkgsLinux.garage_2;
