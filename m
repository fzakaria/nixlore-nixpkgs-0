From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zhon: 2.0.2 -> 2.1.1
Date: Fri, 29 Aug 2025 22:31:30 +0000
Message-ID: <438408.patch.aa094c49ac0b@nixpkgs.nixlore.dev>
In-Reply-To: <438408@nixpkgs.nixlore.dev>
References: <438408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438408/commits/aa094c49ac0b878b04ef849bc9f9d514697b51c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zhon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zhon/default.nix b/pkgs/development/python-modules/zhon/default.nix
index 8148503af317..00473aed7329 100644
--- a/pkgs/development/python-modules/zhon/default.nix
+++ b/pkgs/development/python-modules/zhon/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zhon";
-  version = "2.0.2";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsroten";
     repo = "zhon";
     tag = "v${version}";
-    hash = "sha256-LFuEXu0IPJ6UFHhJKqQHp829wndNypmmhO0yZ1WEAXg=";
+    hash = "sha256-ghZp+5YXmTWf1EJKvdSlqccnxnaLliYR5HxX5DcWXiw=";
   };
 
   build-system = [ hatchling ];
