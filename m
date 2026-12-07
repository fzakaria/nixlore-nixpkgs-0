From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.attn-gym: 0.0.20 -> 0.0.21
Date: Mon, 07 Dec 2026 04:08:37 +0000
Message-ID: <598592.patch.13c8256d97f0@nixpkgs.nixlore.dev>
In-Reply-To: <598592@nixpkgs.nixlore.dev>
References: <598592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598592/commits/13c8256d97f029c7019a47bf98b14572e0587686
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/attn-gym/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/attn-gym/default.nix b/pkgs/development/python-modules/attn-gym/default.nix
index 734663f70d56..78fbfa20bf58 100644
--- a/pkgs/development/python-modules/attn-gym/default.nix
+++ b/pkgs/development/python-modules/attn-gym/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "attn-gym";
-  version = "0.0.20";
+  version = "0.0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "attention-gym";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ftytGXYmSf2iPYWw7towfVk8vEJm5W3xVy3vG5oSSV8=";
+    hash = "sha256-0HWi0x/Haf82n6QYpMVjAOYI2KoVIzSRE3FOc3nihpw=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
