From: "b521f771d8991e6f1d8e65ae05a8d783" <kiwi-uncurled-salt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] added gobjc versions
Date: Thu, 21 Aug 2025 11:31:12 +0000
Message-ID: <435551.patch.7dd343cba85b@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/7dd343cba85b44ecbbd7e2f00ae2a4a8bcfd1894
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobj10/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobj11/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobj12/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobj13/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobj14/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobj15/package.nix | 11 +++++++++++
 pkgs/by-name/go/gobjc9/package.nix | 11 +++++++++++
 7 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/go/gobj10/package.nix
 create mode 100644 pkgs/by-name/go/gobj11/package.nix
 create mode 100644 pkgs/by-name/go/gobj12/package.nix
 create mode 100644 pkgs/by-name/go/gobj13/package.nix
 create mode 100644 pkgs/by-name/go/gobj14/package.nix
 create mode 100644 pkgs/by-name/go/gobj15/package.nix
 create mode 100644 pkgs/by-name/go/gobjc9/package.nix

diff --git a/pkgs/by-name/go/gobj10/package.nix b/pkgs/by-name/go/gobj10/package.nix
new file mode 100644
index 000000000000..3f9c151a70c2
--- /dev/null
+++ b/pkgs/by-name/go/gobj10/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc10 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc10.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobj11/package.nix b/pkgs/by-name/go/gobj11/package.nix
new file mode 100644
index 000000000000..3f9c151a70c2
--- /dev/null
+++ b/pkgs/by-name/go/gobj11/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc10 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc10.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobj12/package.nix b/pkgs/by-name/go/gobj12/package.nix
new file mode 100644
index 000000000000..f93d3f2d78b0
--- /dev/null
+++ b/pkgs/by-name/go/gobj12/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc12 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc12.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobj13/package.nix b/pkgs/by-name/go/gobj13/package.nix
new file mode 100644
index 000000000000..b91457f6227b
--- /dev/null
+++ b/pkgs/by-name/go/gobj13/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc13 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc13.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobj14/package.nix b/pkgs/by-name/go/gobj14/package.nix
new file mode 100644
index 000000000000..7355d16a7dd8
--- /dev/null
+++ b/pkgs/by-name/go/gobj14/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc14 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc14.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobj15/package.nix b/pkgs/by-name/go/gobj15/package.nix
new file mode 100644
index 000000000000..ce9105704c0c
--- /dev/null
+++ b/pkgs/by-name/go/gobj15/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc15 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc15.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
diff --git a/pkgs/by-name/go/gobjc9/package.nix b/pkgs/by-name/go/gobjc9/package.nix
new file mode 100644
index 000000000000..9540ef3f4db9
--- /dev/null
+++ b/pkgs/by-name/go/gobjc9/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc9 }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc9.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
