From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocksdb_{6_23,7_10,8_11,8_3,9_10}: moved to by-name
Date: Fri, 13 Nov 2026 00:30:19 +0000
Message-ID: <587443.patch.8a263c97d2d3@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443/commits/8a263c97d2d37327af238ae64565fc4b201d63fd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb_6_23/package.nix | 16 +++++++
 pkgs/by-name/ro/rocksdb_7_10/package.nix | 16 +++++++
 pkgs/by-name/ro/rocksdb_8_11/package.nix | 16 +++++++
 pkgs/by-name/ro/rocksdb_8_3/package.nix  | 16 +++++++
 pkgs/by-name/ro/rocksdb_9_10/package.nix | 16 +++++++
 pkgs/top-level/all-packages.nix          | 55 ------------------------
 6 files changed, 80 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ro/rocksdb_6_23/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_7_10/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_8_11/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_8_3/package.nix
 create mode 100644 pkgs/by-name/ro/rocksdb_9_10/package.nix

diff --git a/pkgs/by-name/ro/rocksdb_6_23/package.nix b/pkgs/by-name/ro/rocksdb_6_23/package.nix
new file mode 100644
index 000000000000..49361ac92a7f
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_6_23/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "6.23.3";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
+  };
+}
diff --git a/pkgs/by-name/ro/rocksdb_7_10/package.nix b/pkgs/by-name/ro/rocksdb_7_10/package.nix
new file mode 100644
index 000000000000..1e45c4297ed3
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_7_10/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "7.10.2";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-U2ReSrJwjAXUdRmwixC0DQXht/h/6rV8SOf5e2NozIs=";
+  };
+}
diff --git a/pkgs/by-name/ro/rocksdb_8_11/package.nix b/pkgs/by-name/ro/rocksdb_8_11/package.nix
new file mode 100644
index 000000000000..00e18170cf93
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_8_11/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "8.11.4";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-ZrU7G3xeimF3H2LRGBDHOq936u5pH/3nGecM4XEoWc8=";
+  };
+}
diff --git a/pkgs/by-name/ro/rocksdb_8_3/package.nix b/pkgs/by-name/ro/rocksdb_8_3/package.nix
new file mode 100644
index 000000000000..0ac15c2cc77b
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_8_3/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "8.3.2";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
+  };
+}
diff --git a/pkgs/by-name/ro/rocksdb_9_10/package.nix b/pkgs/by-name/ro/rocksdb_9_10/package.nix
new file mode 100644
index 000000000000..ab7302c3dbca
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_9_10/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "9.10.0";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfa53e092419..f65df3bea859 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6120,61 +6120,6 @@ with pkgs;
 
   reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
 
-  rocksdb_9_10 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "9.10.0";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
-    };
-  };
-
-  rocksdb_8_11 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "8.11.4";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-ZrU7G3xeimF3H2LRGBDHOq936u5pH/3nGecM4XEoWc8=";
-    };
-  };
-
-  rocksdb_8_3 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "8.3.2";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-mfIRQ8nkUbZ3Bugy3NAvOhcfzFY84J2kBUIUBcQ2/Qg=";
-    };
-  };
-
-  rocksdb_7_10 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "7.10.2";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-U2ReSrJwjAXUdRmwixC0DQXht/h/6rV8SOf5e2NozIs=";
-    };
-  };
-
-  rocksdb_6_23 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "6.23.3";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
-    };
-  };
-
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
