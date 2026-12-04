From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos-test-driver: update ty rule name
Date: Fri, 04 Dec 2026 12:26:19 +0000
Message-ID: <597478.patch.69996cb9f889@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/69996cb9f88943bf848e9547d448c09c221d2093
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty 0.0.100 renamed the rule `unresolved-attribute` to `missing-attribute`

(cherry picked from commit fad2ece20f270fc93ad5bc6b43fa8849929ea131)
---
 nixos/lib/test-driver/src/test_driver/polling_condition.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/polling_condition.py b/nixos/lib/test-driver/src/test_driver/polling_condition.py
index f3746dc012e7..a02bb1b32e79 100644
--- a/nixos/lib/test-driver/src/test_driver/polling_condition.py
+++ b/nixos/lib/test-driver/src/test_driver/polling_condition.py
@@ -77,7 +77,7 @@ class PollingCondition:
             if condition.__doc__:
                 self.description = condition.__doc__
             else:
-                self.description = condition.__name__  # ty: ignore[unresolved-attribute]
+                self.description = condition.__name__  # ty: ignore[missing-attribute]
         else:
             self.description = str(description)
 
