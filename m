From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] fix: print statment
Date: Mon, 08 Sep 2025 09:46:51 +0000
Message-ID: <441161.patch.baf4945b4805@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/baf4945b48054ef48ac9f7bef35a978fc653b36a
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner_test.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
index 6dd5b55ef639..2f74e12b57ac 100644
--- a/nixos/tests/gitlab/runner_test.py
+++ b/nixos/tests/gitlab/runner_test.py
@@ -123,7 +123,7 @@ def test_runner_registered(r: Runner):
     Test that the runner `r` is registered in Gitlab and its status is active.
     """
 
-    print("==> Check that runner '{r.name}' is registered.")
+    print(f"==> Check that runner '{r.name}' is registered.")
 
     resp = vms.gitlab.execute(
         f"""
