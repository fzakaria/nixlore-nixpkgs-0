From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/77] nixos/test-driver: provide QemuMachine, NspawnMachine types to testScript
Date: Thu, 02 Apr 2026 13:19:07 +0000
Message-ID: <506019.patch.fd2eb432697f@nixpkgs.nixlore.dev>
In-Reply-To: <506019@nixpkgs.nixlore.dev>
References: <506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506019/commits/fd2eb432697f3cbb1aed941ca821753a1778584b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index a457f7ed1be3..67c0172c3f5d 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -244,6 +244,8 @@ class Driver:
             serial_stdout_on=self.serial_stdout_on,
             polling_condition=self.polling_condition,
             BaseMachine=BaseMachine,  # for typing
+            QemuMachine=QemuMachine,  # for typing
+            NspawnMachine=NspawnMachine,  # for typing
             t=AssertionTester(),
             debug=self.debug,
         )
