From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liger-kernel: 0.8.5 -> 0.8.6
Date: Wed, 09 Dec 2026 07:24:54 +0000
Message-ID: <599717.patch.d5de939b865a@nixpkgs.nixlore.dev>
In-Reply-To: <599717@nixpkgs.nixlore.dev>
References: <599717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599717/commits/d5de939b865a7f69652c898518fed752bed66ea2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liger-kernel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
index c94442504d46..40fda09b7c8e 100644
--- a/pkgs/development/python-modules/liger-kernel/default.nix
+++ b/pkgs/development/python-modules/liger-kernel/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "liger-kernel";
-  version = "0.8.5";
+  version = "0.8.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "linkedin";
     repo = "liger-kernel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gsdp+3+r7Vlx+bJurjKZSM5ZK7ucsR2TNWvcMImg7uw=";
+    hash = "sha256-AmzYFl6OknK+p+dkOsllC6MZ+flgZwz4ukYM+yNg7u4=";
   };
 
   build-system = [
