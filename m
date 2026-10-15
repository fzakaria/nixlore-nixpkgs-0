From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dunamai: 1.26.2 -> 1.26.3
Date: Thu, 15 Oct 2026 09:36:18 +0000
Message-ID: <574373.patch.8da91233079e@nixpkgs.nixlore.dev>
In-Reply-To: <574373@nixpkgs.nixlore.dev>
References: <574373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574373/commits/8da91233079eb6218209b2321b21773b0fc19117
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: https://github.com/mtkennerly/dunamai/releases
---
 pkgs/development/python-modules/dunamai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 0030d7984cb0..8912162c92bf 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dunamai";
-  version = "1.26.2";
+  version = "1.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "dunamai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pP0KeQ1tThvBomQIlrWNCVzB8ghR9rfaLm5NeBKwiuE=";
+    hash = "sha256-8R9ASAkn7cBWC1ZI4/k9b9rISpAEgyL9NJQDvQnbj+o=";
   };
 
   build-system = [ poetry-core ];
