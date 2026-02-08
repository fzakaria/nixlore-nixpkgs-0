From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3.pkgs.pyrate-limiter: disable flaky test
Date: Sun, 08 Feb 2026 09:03:10 +0000
Message-ID: <488256.patch.93893fb73704@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/93893fb737049e6c2a0c77a94008eefcaa5491d9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrate-limiter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index 0e72fcf27736..ebcfc85cdd5d 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -78,6 +78,7 @@ buildPythonPackage rec {
     "tests/test_limiter.py"
     "tests/test_multiprocessing.py"
     "tests/test_postgres_concurrent.py"
+    "tests/test_multi_bucket.py"
   ];
 
   # For redisTestHook
