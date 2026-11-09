From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] libxc_7: move to pkgs/by-name
Date: Mon, 09 Nov 2026 15:34:04 +0000
Message-ID: <585531.patch.730b038edb75@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/730b038edb750a0682ff9bbf9651e7246abef35c
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc_7/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/libxc_7/package.nix

diff --git a/pkgs/by-name/li/libxc_7/package.nix b/pkgs/by-name/li/libxc_7/package.nix
new file mode 100644
index 000000000000..07f695208852
--- /dev/null
+++ b/pkgs/by-name/li/libxc_7/package.nix
@@ -0,0 +1,5 @@
+{
+  libxc,
+}:
+
+libxc.override { version = "7.1.2"; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff917aa64c8d..b0e9b60df8d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9409,8 +9409,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  libxc_7 = pkgs.libxc.override { version = "7.1.2"; };
-
   molbar = with python3Packages; toPythonApplication molbar;
 
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
