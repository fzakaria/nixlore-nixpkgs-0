From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tokenizers: fixed forced Rust system packages
Date: Fri, 16 Oct 2026 05:27:38 +0000
Message-ID: <574709.patch.f584aeaa17da@nixpkgs.nixlore.dev>
In-Reply-To: <574709@nixpkgs.nixlore.dev>
References: <574709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574709/commits/f584aeaa17da1e04944fb2e1cb2d5178034f68d1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenizers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index 4b73b4c38b9a..a8fd18a280fb 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -14,6 +14,7 @@
 
   # buildInputs
   openssl,
+  oniguruma,
 
   # dependencies
   huggingface-hub,
@@ -89,6 +90,7 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    oniguruma
   ];
 
   dependencies = [
