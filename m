From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kolla: don't test coverage
Date: Mon, 16 Mar 2026 03:48:26 +0000
Message-ID: <500285.patch.f999c01310c0@nixpkgs.nixlore.dev>
In-Reply-To: <500285@nixpkgs.nixlore.dev>
References: <500285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500285/commits/f999c01310c09c094974e2596612bf5fb5f470c6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kolla/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
index 066fc52f6cab..5322f07a6ebe 100644
--- a/pkgs/by-name/ko/kolla/package.nix
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -54,7 +54,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     stestr
     oslotest
     hacking
-    coverage
     bashate
   ];
 
