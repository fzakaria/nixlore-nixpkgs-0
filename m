From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] jpylyzer: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:51 +0000
Message-ID: <575218.patch.08c58bb54073@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/08c58bb54073a9eadcbfe195cad3c34031fdce98
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpylyzer/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/jp/jpylyzer/package.nix

diff --git a/pkgs/by-name/jp/jpylyzer/package.nix b/pkgs/by-name/jp/jpylyzer/package.nix
new file mode 100644
index 000000000000..28f37185be83
--- /dev/null
+++ b/pkgs/by-name/jp/jpylyzer/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.jpylyzer
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4a59d9edf7a..8264bce789bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2004,8 +2004,6 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
-  jpylyzer = with python3Packages; toPythonApplication jpylyzer;
-
   jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
 
   json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
