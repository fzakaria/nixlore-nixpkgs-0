From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri-system-settings: Add OCR for configured printers
Date: Wed, 16 Sep 2026 01:53:18 +0000
Message-ID: <563747.patch.226d3d268317@nixpkgs.nixlore.dev>
In-Reply-To: <563747@nixpkgs.nixlore.dev>
References: <563747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563747/commits/226d3d268317466059fd72831beaa2a7857d3e92
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there is now a default "_tmp" printer registered, so this check started failing.
---
 nixos/tests/lomiri-system-settings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index c267a0ef3157..82acd44c6d97 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -93,7 +93,7 @@
         {
           name = "printing";
           type = "internal";
-          element = "no printers configured";
+          element = "Configured printers|no printers configured";
         }
         {
           name = "mouse";
