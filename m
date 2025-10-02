From: "Basil Keeler" <basil.keeler@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.6 -> 2.7
Date: Thu, 02 Oct 2025 06:29:49 +0000
Message-ID: <447914.patch.6ae5586752a9@nixpkgs.nixlore.dev>
In-Reply-To: <447914@nixpkgs.nixlore.dev>
References: <447914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447914/commits/6ae5586752a99a2837542b3ee80143b10d5d2acd
X-GitHub-Login: TotalChaos05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index bca1f3039aa0..27cb9f581ac8 100644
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
-    tag = version;
-    hash = "sha256-MGfTuQcVChI4g7RONiTZZ4a5uX5SDjfLeMxbLIZ7VH4=";
+    tag = "2.7";
+    hash = "sha256-wtYF9H56IARkrFbChtuhWtOietA88khQJSOpfDtGQro=";
   };
 
   nativeBuildInputs = [
