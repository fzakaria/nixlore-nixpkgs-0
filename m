From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclint: fix build
Date: Mon, 23 Mar 2026 04:55:17 +0000
Message-ID: <502401.patch.4f01ee4144dd@nixpkgs.nixlore.dev>
In-Reply-To: <502401@nixpkgs.nixlore.dev>
References: <502401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502401/commits/4f01ee4144dd679619fdb8898500f2d2dd5e2e0b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tc/tclint/package.nix b/pkgs/by-name/tc/tclint/package.nix
index 321d62070eb5..454126d1aac6 100644
--- a/pkgs/by-name/tc/tclint/package.nix
+++ b/pkgs/by-name/tc/tclint/package.nix
@@ -34,6 +34,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "importlib-metadata"
     "pathspec"
+    "voluptuous"
   ];
   dependencies = with pythonPackages; [
     importlib-metadata
