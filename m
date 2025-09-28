From: "Scott McKendry" <39483124+scottmckendry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.6 -> 2.7
Date: Sun, 28 Sep 2025 18:29:52 +0000
Message-ID: <446959.patch.58f596564069@nixpkgs.nixlore.dev>
In-Reply-To: <446959@nixpkgs.nixlore.dev>
References: <446959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446959/commits/58f59656406938d18adbbc846839c1cb0d4e7922
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index bca1f3039aa0..1e8eb98a3d1c 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waypaper";
-  version = "2.6";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "waypaper";
     tag = version;
-    hash = "sha256-MGfTuQcVChI4g7RONiTZZ4a5uX5SDjfLeMxbLIZ7VH4=";
+    hash = "sha256-wtYF9H56IARkrFbChtuhWtOietA88khQJSOpfDtGQro=";
   };
 
   nativeBuildInputs = [
