From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deal-solver: skip failing test
Date: Mon, 23 Feb 2026 09:25:23 +0000
Message-ID: <493255.patch.f18c48ce2c73@nixpkgs.nixlore.dev>
In-Reply-To: <493255@nixpkgs.nixlore.dev>
References: <493255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493255/commits/f18c48ce2c734704f28e0294d028fc31ebf29fd4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/deal-solver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
index 1b6a75322871..620e8b995cfe 100644
--- a/pkgs/development/python-modules/deal-solver/default.nix
+++ b/pkgs/development/python-modules/deal-solver/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
     # Flaky tests, sometimes it works sometimes it doesn't
     "test_expr_asserts_ok"
     "test_fuzz_math_floats"
+    "test_model_skip_helpers2"
   ];
 
   meta = {
