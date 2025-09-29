From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tbm-utils: relax pendulum
Date: Mon, 29 Sep 2025 07:18:04 +0000
Message-ID: <447096.patch.2c9b61c0baf1@nixpkgs.nixlore.dev>
In-Reply-To: <447096@nixpkgs.nixlore.dev>
References: <447096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447096/commits/2c9b61c0baf188ba7d6dc8cd6ccc2be57c0df90f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tbm-utils/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tbm-utils/default.nix b/pkgs/development/python-modules/tbm-utils/default.nix
index 5f0771129d6c..b76d95cbda02 100644
--- a/pkgs/development/python-modules/tbm-utils/default.nix
+++ b/pkgs/development/python-modules/tbm-utils/default.nix
@@ -47,7 +47,10 @@ buildPythonPackage rec {
       --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
   '';
 
-  pythonRelaxDeps = [ "attrs" ];
+  pythonRelaxDeps = [
+    "attrs"
+    "pendulum"
+  ];
 
   build-system = [ poetry-core ];
 
