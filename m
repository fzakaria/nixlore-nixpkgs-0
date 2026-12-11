From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastspec: 0.2.12 -> 0.2.13
Date: Fri, 11 Dec 2026 04:12:34 +0000
Message-ID: <600617.patch.2598ed497db7@nixpkgs.nixlore.dev>
In-Reply-To: <600617@nixpkgs.nixlore.dev>
References: <600617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600617/commits/2598ed497db79bdcdacc954f8b791715939689aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
index c36db13bcef3..b5c7a17372a0 100644
--- a/pkgs/development/python-modules/fastspec/default.nix
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastspec";
-  version = "0.2.12";
+  version = "0.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastspec";
     tag = finalAttrs.version;
-    hash = "sha256-HYe6+ZB7gAsXVG+ksFAw40lkXBtyFaKZfdUaLbJbNS8=";
+    hash = "sha256-xh6YjmtgNX7lXRF/MwvPWWINqSXN+40NGz4ru67BxG8=";
   };
 
   build-system = [ setuptools ];
