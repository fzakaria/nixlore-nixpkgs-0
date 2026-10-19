From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check50: 3.4.0 -> 3.5.1
Date: Mon, 19 Oct 2026 16:51:11 +0000
Message-ID: <576045.patch.b955145d7cb1@nixpkgs.nixlore.dev>
In-Reply-To: <576045@nixpkgs.nixlore.dev>
References: <576045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576045/commits/b955145d7cb1fe4fecb7c30a98816ec0d7fa8c01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check50/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/check50/package.nix b/pkgs/by-name/ch/check50/package.nix
index fe585bbd7524..7f2ce4897247 100644
--- a/pkgs/by-name/ch/check50/package.nix
+++ b/pkgs/by-name/ch/check50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "check50";
-  version = "3.4.0";
+  version = "3.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "check50";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WxFdXECIjbTxHK65BFnxOroEYzu7iOJwm15gIjitLA=";
+    hash = "sha256-0C4WafHMSH9kZCQajxjToaKKoueq88iUBJXYET8fSNs=";
   };
 
   build-system = [
