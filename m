From: "jjtt" <3908945+jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: 3.1.0 -> 3.2.0
Date: Sun, 02 Nov 2025 19:48:54 +0000
Message-ID: <457889.patch.9e0dfb285d24@nixpkgs.nixlore.dev>
In-Reply-To: <457889@nixpkgs.nixlore.dev>
References: <457889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457889/commits/9e0dfb285d24be66639b15f97d804760c8c45579
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cfv-project/cfv/compare/v3.1.0...v3.2.0

Changelog: https://github.com/cfv-project/cfv/releases/tag/v3.2.0
---
 pkgs/by-name/cf/cfv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
index 46d62a01571b..0747353ab1eb 100644
--- a/pkgs/by-name/cf/cfv/package.nix
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cfv";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cfv-project";
     repo = "cfv";
     tag = "v${version}";
-    sha256 = "1wxf30gsijsdvhv5scgkq0bqi8qi4dgs9dwppdrca5wxgy7a8sn5";
+    sha256 = "sha256-vKlnW6Z0Rg2bptU5fxIKDaOY2b+WY/fgaYZQu5tBU44=";
   };
 
   build-system = with python3.pkgs; [
