From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] relic: 8.2.0 -> 8.3.0
Date: Sat, 05 Dec 2026 02:49:34 +0000
Message-ID: <597770.patch.6553fc17a9a3@nixpkgs.nixlore.dev>
In-Reply-To: <597770@nixpkgs.nixlore.dev>
References: <597770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597770/commits/6553fc17a9a3c29cef3639a04de727578774e9d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/relic/package.nix b/pkgs/by-name/re/relic/package.nix
index 037ae5ca7ab4..a05de4c38cce 100644
--- a/pkgs/by-name/re/relic/package.nix
+++ b/pkgs/by-name/re/relic/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "relic";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "sassoftware";
     repo = "relic";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dXvKbuAJCL+H0Gh0ZF1VvtY+7cgjq7gs8zwtenI3JuI=";
+    sha256 = "sha256-frVcE/UREdnmVVlRHqj18Y0sCJdAJIiFJjsLfDjtmiw=";
   };
 
-  vendorHash = "sha256-3ERGIZZM8hNbt8kYApcqaL2LJ3V5aloSsmJavX2VSpw=";
+  vendorHash = "sha256-9RWpwH1TC3jLQA0cTN6VbG/Ip4hDGdoKKIe+Q2+i/R8=";
 
   ldflags = [
     "-s"
