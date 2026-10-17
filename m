From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] datalad-gooey: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:40 +0000
Message-ID: <575218.patch.00850b2aa4eb@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/00850b2aa4ebfb9b180f257b53e68de013205a05
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datalad-gooey/package.nix | 1 +
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/da/datalad-gooey/package.nix

diff --git a/pkgs/by-name/da/datalad-gooey/package.nix b/pkgs/by-name/da/datalad-gooey/package.nix
new file mode 100644
index 000000000000..00a7fdaf38f8
--- /dev/null
+++ b/pkgs/by-name/da/datalad-gooey/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.datalad-gooey
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2d472f3d353..5544f04308f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -999,8 +999,6 @@ with pkgs;
 
   winbox = winbox4;
 
-  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
-
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
   gerrit_3_12 = callPackage ../by-name/ge/gerrit/3_12.nix { };
