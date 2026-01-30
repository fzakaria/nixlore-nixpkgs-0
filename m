From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prism-model-checker: 4.9 -> 4.10
Date: Fri, 30 Jan 2026 02:14:13 +0000
Message-ID: <485215.patch.aee0f5547aea@nixpkgs.nixlore.dev>
In-Reply-To: <485215@nixpkgs.nixlore.dev>
References: <485215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485215/commits/aee0f5547aea4aa3fb3e85716ac734148d594890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prism-model-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
index 5ab420365150..f1709ec2f727 100644
--- a/pkgs/by-name/pr/prism-model-checker/package.nix
+++ b/pkgs/by-name/pr/prism-model-checker/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "prism-model-checker";
-  version = "4.9";
+  version = "4.10";
 
   src = fetchFromGitHub {
     owner = "prismmodelchecker";
     repo = "prism";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eoyMGrXta49j2h/bStPuzrF6OZd/l2aQBngPbTZEvAo=";
+    hash = "sha256-b5YjG/69ZcFxLtW5L6WJOmQBiMegywKgkIiZT42uthQ=";
   };
 
   nativeBuildInputs = [
