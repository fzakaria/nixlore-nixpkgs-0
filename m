From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.lomiri.desktop-ayatana-indicator-power: Update indicator OCR
Date: Wed, 23 Sep 2026 13:38:02 +0000
Message-ID: <566204.patch.72bb5944751c@nixpkgs.nixlore.dev>
In-Reply-To: <566204@nixpkgs.nixlore.dev>
References: <566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566204/commits/72bb5944751c5cccc57c0662d937bee10715ee1f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 3fd869c24cfa..43f6bc13f9db 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -830,8 +830,9 @@ in
       name = "power";
       left = 2;
       ocr = [
-        "Charge"
-        "Battery"
+        "Keep screen"
+        "screen on"
+        "Battery settings"
       ];
     }
     {
