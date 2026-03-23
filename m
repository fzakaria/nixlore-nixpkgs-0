From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canaille: don't test coverage
Date: Mon, 23 Mar 2026 00:55:37 +0000
Message-ID: <502364.patch.d3203d2dbd03@nixpkgs.nixlore.dev>
In-Reply-To: <502364@nixpkgs.nixlore.dev>
References: <502364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502364/commits/d3203d2dbd03fb2626949adbfd6033ca8ce95864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canaille/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 7d0c5a36a0dd..fa8a97c63beb 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -48,7 +48,6 @@ python.pkgs.buildPythonApplication rec {
     [
       pytestCheckHook
       postgresql
-      coverage
       flask-webtest
       pyquery
       pytest-cov-stub
