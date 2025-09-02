From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch-dl: fix build (allow lxml==6)
Date: Tue, 02 Sep 2025 03:38:33 +0000
Message-ID: <439410.patch.308f77bfb594@nixpkgs.nixlore.dev>
In-Reply-To: <439410@nixpkgs.nixlore.dev>
References: <439410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439410/commits/308f77bfb5941af8d10f60afdf8b9a1d88cc2762
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itch-dl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/it/itch-dl/package.nix b/pkgs/by-name/it/itch-dl/package.nix
index 99fb664572e4..178778960bbe 100644
--- a/pkgs/by-name/it/itch-dl/package.nix
+++ b/pkgs/by-name/it/itch-dl/package.nix
@@ -35,6 +35,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "urllib3"
     "beautifulsoup4"
+    "lxml"
   ];
 
   meta = {
