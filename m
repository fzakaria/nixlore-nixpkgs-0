From: "Alexis Lapierre" <128792625+Alexis-Lapierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydrus: 673 -> 675
Date: Sun, 14 Jun 2026 14:44:39 +0000
Message-ID: <531674.patch.64a633ed6d21@nixpkgs.nixlore.dev>
In-Reply-To: <531674@nixpkgs.nixlore.dev>
References: <531674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531674/commits/64a633ed6d21ec984fd7c4829156efa56c138f5f
X-GitHub-Login: Alexis-Lapierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index ddcdfe8a0c10..2a9ef9e7c826 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hydrus";
-  version = "673";
+  version = "675";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "hydrusnetwork";
     repo = "hydrus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VSKOwMg/gUm2v2YwbWWF0KxHaF1dJj9+Kh4ogGqDRNc=";
+    hash = "sha256-c/jt7CnGCbyTEtR/OW0IkRp9OeUnypfuS+yUZR6Nshs=";
   };
 
   nativeBuildInputs = [
