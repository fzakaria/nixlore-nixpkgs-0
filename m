From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simulide: migrate versions to wrappers
Date: Tue, 24 Mar 2026 16:03:56 +0000
Message-ID: <503087.patch.f77ae5883f6a@nixpkgs.nixlore.dev>
In-Reply-To: <503087@nixpkgs.nixlore.dev>
References: <503087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503087/commits/f77ae5883f6a97d0405c41da17c20adf2457aabf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide_0_4_15/package.nix | 7 +++++++
 pkgs/by-name/si/simulide_1_0_0/package.nix  | 8 ++++++++
 pkgs/by-name/si/simulide_1_1_0/package.nix  | 7 +++++++
 pkgs/by-name/si/simulide_1_2_0/package.nix  | 7 +++++++
 pkgs/top-level/all-packages.nix             | 5 -----
 5 files changed, 29 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/si/simulide_0_4_15/package.nix
 create mode 100644 pkgs/by-name/si/simulide_1_0_0/package.nix
 create mode 100644 pkgs/by-name/si/simulide_1_1_0/package.nix
 create mode 100644 pkgs/by-name/si/simulide_1_2_0/package.nix

diff --git a/pkgs/by-name/si/simulide_0_4_15/package.nix b/pkgs/by-name/si/simulide_0_4_15/package.nix
new file mode 100644
index 000000000000..7bc0849d4790
--- /dev/null
+++ b/pkgs/by-name/si/simulide_0_4_15/package.nix
@@ -0,0 +1,7 @@
+{
+  simulide,
+}:
+
+simulide.override {
+  versionNum = "0.4.15";
+}
diff --git a/pkgs/by-name/si/simulide_1_0_0/package.nix b/pkgs/by-name/si/simulide_1_0_0/package.nix
new file mode 100644
index 000000000000..96e39220bdf2
--- /dev/null
+++ b/pkgs/by-name/si/simulide_1_0_0/package.nix
@@ -0,0 +1,8 @@
+{
+  simulide,
+}:
+
+simulide.override {
+  versionNum = "1.0.0";
+
+}
diff --git a/pkgs/by-name/si/simulide_1_1_0/package.nix b/pkgs/by-name/si/simulide_1_1_0/package.nix
new file mode 100644
index 000000000000..b0d05245094d
--- /dev/null
+++ b/pkgs/by-name/si/simulide_1_1_0/package.nix
@@ -0,0 +1,7 @@
+{
+  simulide,
+}:
+
+simulide.override {
+  versionNum = "1.1.0";
+}
diff --git a/pkgs/by-name/si/simulide_1_2_0/package.nix b/pkgs/by-name/si/simulide_1_2_0/package.nix
new file mode 100644
index 000000000000..3e4b1129cba3
--- /dev/null
+++ b/pkgs/by-name/si/simulide_1_2_0/package.nix
@@ -0,0 +1,7 @@
+{
+  simulide,
+}:
+
+simulide.override {
+  versionNum = "1.2.0";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75de0d300208..a13d58a418e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11796,11 +11796,6 @@ with pkgs;
 
   ### SCIENCE / ELECTRONICS
 
-  simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
-  simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
-  simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
-  simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
-
   eagle = libsForQt5.callPackage ../applications/science/electronics/eagle/eagle.nix { };
 
   degate = libsForQt5.callPackage ../applications/science/electronics/degate { };
