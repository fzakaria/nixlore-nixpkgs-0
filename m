From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.iterfzf: 1.8.0.62.0 -> 1.9.0.67.0
Date: Mon, 26 Jan 2026 11:20:11 +0000
Message-ID: <483947.patch.0b6507e858c6@nixpkgs.nixlore.dev>
In-Reply-To: <483947@nixpkgs.nixlore.dev>
References: <483947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483947/commits/0b6507e858c6f4e64b983a803a949355de5501ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iterfzf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index a4a491024339..bfbdffd2ca41 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "iterfzf";
-  version = "1.8.0.62.0";
+  version = "1.9.0.67.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dahlia";
     repo = "iterfzf";
     tag = version;
-    hash = "sha256-eLgF+9p+sqxWR1VkSoeL0NPDMamzUYbql4gMeG8fyNY=";
+    hash = "sha256-Giw5d0X8/1PXK1j428LJjg+Gqadm93C51mLfrYc5J94=";
   };
 
   postPatch = ''
