From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] clevercsv: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:03 +0000
Message-ID: <575218.patch.c9cf97501b6b@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/c9cf97501b6bf5c39d0a64f43827b1d49453bf41
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevercsv/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/clevercsv/package.nix

diff --git a/pkgs/by-name/cl/clevercsv/package.nix b/pkgs/by-name/cl/clevercsv/package.nix
new file mode 100644
index 000000000000..4177eb6e2bc1
--- /dev/null
+++ b/pkgs/by-name/cl/clevercsv/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.clevercsv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3384f30de40..0955e8d0dac6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1335,8 +1335,6 @@ with pkgs;
       '';
     });
 
-  clevercsv = with python3Packages; toPythonApplication clevercsv;
-
   cleanit = with python3Packages; toPythonApplication cleanit;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
