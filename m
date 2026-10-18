From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.php: remove
Date: Sun, 18 Oct 2026 21:52:25 +0000
Message-ID: <575759.patch.477538c03add@nixpkgs.nixlore.dev>
In-Reply-To: <575759@nixpkgs.nixlore.dev>
References: <575759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575759/commits/477538c03addbfcd76938b12cbf81d53bd1b8a84
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes no sense to have tests for each versioned attribute AND the
default php version.
---
 nixos/tests/all-tests.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a56849c29d5..7f7d5bf7097b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1493,10 +1493,6 @@ in
   phosh = runTest ./phosh.nix;
   photonvision = runTest ./photonvision.nix;
   photoprism = runTest ./photoprism.nix;
-  php = import ./php/default.nix {
-    inherit runTest;
-    php = pkgs.php;
-  };
   php82 = import ./php/default.nix {
     inherit runTest;
     php = pkgs.php82;
