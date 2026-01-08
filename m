From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] nixos/test-driver: fix typo
Date: Thu, 08 Jan 2026 15:41:41 +0000
Message-ID: <478109.patch.197287daf457@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109/commits/197287daf45715354d13bbb4972689d98a91989d
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jeremy Fleischman <jeremyfleischman@gmail.com>
---
 nixos/lib/test-driver/src/test_driver/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 422cf3917233..557cb1ff8142 100755
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -16,7 +16,7 @@ from test_driver.logger import (
 
 
 class EnvDefault(argparse.Action):
-    """An argpars Action that takes values from the specified
+    """An argparse Action that takes values from the specified
     environment variable as the flags default value.
     """
 
