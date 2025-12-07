From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] freebsd.libnetgraph: init
Date: Sun, 07 Dec 2025 05:39:05 +0000
Message-ID: <468621.patch.f6f7152bb606@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/f6f7152bb606f800a3f5781d16ab39ec1d9c029c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix
new file mode 100644
index 000000000000..f24cfda716dc
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libnetgraph";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
