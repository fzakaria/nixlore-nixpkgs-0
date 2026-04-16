From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-test-driver: drop unneeded sentinel object
Date: Thu, 16 Apr 2026 10:57:28 +0000
Message-ID: <510561.patch.c62f8fff2ecc@nixpkgs.nixlore.dev>
In-Reply-To: <510561@nixpkgs.nixlore.dev>
References: <510561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510561/commits/c62f8fff2eccf4c8101f176eb9cb1407ec8b0041
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 50b6fdb2170d..0bbf80f76a12 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -27,8 +27,6 @@ from test_driver.machine import (
 from test_driver.polling_condition import PollingCondition
 from test_driver.vlan import VLan
 
-SENTINEL = object()
-
 
 class AssertionTester(TestCase):
     """
