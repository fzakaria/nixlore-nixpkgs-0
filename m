From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knowsmore: 0.1.51 -> 0.1.52
Date: Thu, 22 Oct 2026 14:11:04 +0000
Message-ID: <577399.patch.3591546b61a0@nixpkgs.nixlore.dev>
In-Reply-To: <577399@nixpkgs.nixlore.dev>
References: <577399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577399/commits/3591546b61a0763802d831576f9ccb3beef99d07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knowsmore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knowsmore/package.nix b/pkgs/by-name/kn/knowsmore/package.nix
index 77ea63f6ff98..6b08c16dc3bb 100644
--- a/pkgs/by-name/kn/knowsmore/package.nix
+++ b/pkgs/by-name/kn/knowsmore/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "knowsmore";
-  version = "0.1.51";
+  version = "0.1.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "helviojunior";
     repo = "knowsmore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GpFcRLPyWmkqyF4cpsm7uNv2U1TTJI0NoRV6IQQiQw4=";
+    hash = "sha256-duNYODXWYAXAx6zjhtmiHNdImipJsGoalpfVpnuAzq4=";
   };
 
   pythonRelaxDeps = [
