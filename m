From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.energieleser: 0.1.5 -> 0.1.6
Date: Mon, 03 Aug 2026 06:44:09 +0000
Message-ID: <548702.patch.440e91b813a2@nixpkgs.nixlore.dev>
In-Reply-To: <548702@nixpkgs.nixlore.dev>
References: <548702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548702/commits/440e91b813a27cef0fad69c34ccd2bd19b846d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/energieleser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energieleser/default.nix b/pkgs/development/python-modules/energieleser/default.nix
index f01d2c2a223a..ec82ab412e1e 100644
--- a/pkgs/development/python-modules/energieleser/default.nix
+++ b/pkgs/development/python-modules/energieleser/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "energieleser";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nineti-GmbH";
     repo = "energieleser.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vJ4eJaf0ue4N9aXwsPR79sTVt3NM1GKNw5XomhQUUdU=";
+    hash = "sha256-bg+XdASeegWLWU7kjywmMSih3SarVB3Mc2YHVCnU93w=";
   };
 
   build-system = [ poetry-core ];
