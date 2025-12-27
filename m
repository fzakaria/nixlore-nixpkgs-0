From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: fix formatting to fix build
Date: Sat, 27 Dec 2025 23:20:21 +0000
Message-ID: <474664.patch.77ed311f073c@nixpkgs.nixlore.dev>
In-Reply-To: <474664@nixpkgs.nixlore.dev>
References: <474664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474664/commits/77ed311f073c30341068f5b5c7be4277a8df91e0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 5d216a5d7c7a..f722d36ae40e 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -110,8 +110,7 @@ def retry(fn: Callable, timeout_seconds: int = 900) -> None:
 
     if not fn(True):
         raise RequestedAssertionFailed(
-            f"action timed out after {elapsed:.2f} seconds "
-            f"(timeout={timeout_seconds})"
+            f"action timed out after {elapsed:.2f} seconds (timeout={timeout_seconds})"
         )
 
 
