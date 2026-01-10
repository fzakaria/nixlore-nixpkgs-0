From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-aio: 2.0.0 -> 1.9.0
Date: Sat, 10 Jan 2026 13:54:10 +0000
Message-ID: <478734.patch.6165f100ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <478734@nixpkgs.nixlore.dev>
References: <478734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478734/commits/6165f100ed7b5a01cc2460a77ea9ba5f83320005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-aio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-aio/default.nix b/pkgs/development/python-modules/pytest-aio/default.nix
index 053d96ad8e17..818f7e29bfcf 100644
--- a/pkgs/development/python-modules/pytest-aio/default.nix
+++ b/pkgs/development/python-modules/pytest-aio/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-aio";
-  version = "2.0.0";
+  version = "1.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
