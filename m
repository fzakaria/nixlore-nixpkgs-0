From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swifter: 1.4.0 -> 1.4.1
Date: Thu, 10 Dec 2026 07:56:02 +0000
Message-ID: <600214.patch.fa50e797dbf6@nixpkgs.nixlore.dev>
In-Reply-To: <600214@nixpkgs.nixlore.dev>
References: <600214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600214/commits/fa50e797dbf63a0cb7f132170e864c29fd136fc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swifter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swifter/default.nix b/pkgs/development/python-modules/swifter/default.nix
index 5635f80f66af..35298b178fc3 100644
--- a/pkgs/development/python-modules/swifter/default.nix
+++ b/pkgs/development/python-modules/swifter/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "swifter";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmcarpenter2";
     repo = "swifter";
     tag = version;
-    hash = "sha256-lgdf8E9GGjeLY4ERzxqtjQuYVtdtIZt2HFLSiNBbtX4=";
+    hash = "sha256-leI/Pe84+TZ+cWZyPDRJzGiFAiqm9O+v2sDhOuUF9Fg=";
   };
 
   build-system = [ setuptools ];
