From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclint: 0.7.0 -> 0.8.0
Date: Wed, 25 Mar 2026 20:48:10 +0000
Message-ID: <503501.patch.0b832f8d384a@nixpkgs.nixlore.dev>
In-Reply-To: <503501@nixpkgs.nixlore.dev>
References: <503501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503501/commits/0b832f8d384aef6076a8dfc5e68e74dd577fb4ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tclint/package.nix b/pkgs/by-name/tc/tclint/package.nix
index 454126d1aac6..b602814a48fe 100644
--- a/pkgs/by-name/tc/tclint/package.nix
+++ b/pkgs/by-name/tc/tclint/package.nix
@@ -16,14 +16,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "tclint";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nmoroze";
     repo = "tclint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GkWQlOmPh/IpkdcNKkaHJoVDD2r5wCSFeMZA96dxiXM=";
+    hash = "sha256-HEmNdDq8xeGHCLJRvGGa13KaX7iLyyNkv3nYcJsZjrw=";
   };
 
   build-system = with pythonPackages; [
