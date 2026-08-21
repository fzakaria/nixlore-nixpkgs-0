From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-technove: 2.1.2 -> 2.1.3
Date: Fri, 21 Aug 2026 15:47:45 +0000
Message-ID: <555111.patch.395f547c68a4@nixpkgs.nixlore.dev>
In-Reply-To: <555111@nixpkgs.nixlore.dev>
References: <555111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555111/commits/395f547c68a46a38c680429ea60f8d8ecc6e250a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-technove/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-technove/default.nix b/pkgs/development/python-modules/python-technove/default.nix
index 14d6c1fbe62d..0f68ab83a6b7 100644
--- a/pkgs/development/python-modules/python-technove/default.nix
+++ b/pkgs/development/python-modules/python-technove/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-technove";
-  version = "2.1.2";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "pytechnove";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hbwrfib+ugjpYnVCuZZfbr+9eBeLN4q7WE5G2xGD0nk=";
+    hash = "sha256-8POreYBoGBKBsN+4EA7wenj90hKgqgFi1sfMp3S4/7Q=";
   };
 
   build-system = [ poetry-core ];
