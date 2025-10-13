From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signify: 0.8.1 -> 0.9.1
Date: Mon, 13 Oct 2025 02:55:52 +0000
Message-ID: <451533.patch.3dc78507a5c8@nixpkgs.nixlore.dev>
In-Reply-To: <451533@nixpkgs.nixlore.dev>
References: <451533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451533/commits/3dc78507a5c8d27aecea66c2b3a01fd600910dc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
index 57b60a4efbc2..b4121166c4ea 100644
--- a/pkgs/development/python-modules/signify/default.nix
+++ b/pkgs/development/python-modules/signify/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "signify";
-  version = "0.8.1";
+  version = "0.9.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "ralphje";
     repo = "signify";
     tag = "v${version}";
-    hash = "sha256-kEQPoCNO3jGucnqYKRKOivaBtHHX4SMW9KALBMqqqVo=";
+    hash = "sha256-UnhH9z5bjcydxM5DkEVFYkb9jGB8fcbYKAwyZIY99jQ=";
   };
 
   build-system = [ setuptools ];
