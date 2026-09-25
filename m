From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensaml-cpp: 3.0.1 -> 3.3.1
Date: Fri, 25 Sep 2026 14:29:19 +0000
Message-ID: <566870.patch.1d8161324a1c@nixpkgs.nixlore.dev>
In-Reply-To: <566870@nixpkgs.nixlore.dev>
References: <566870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566870/commits/1d8161324a1c8baaee36780be8fc467603f8e424
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensaml-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index 4551f85acdeb..0f509cfb7a4f 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensaml-cpp";
-  version = "3.0.1";
+  version = "3.3.1";
 
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-opensaml";
     tag = finalAttrs.version;
-    hash = "sha256-iBfKM40SzCiDGHacnxc7zZdvOYbCy9NEWjhPzCvWQ1c=";
+    hash = "sha256-/9ba1/fBc1pVleGswb/UBs6bcnu1oEUb+tu+5NN9IJM=";
   };
 
   buildInputs = [
