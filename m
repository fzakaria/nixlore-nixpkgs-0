From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] freebsd.libdevinfo: init
Date: Sun, 07 Dec 2025 05:39:04 +0000
Message-ID: <468621.patch.81c7ccd3c45d@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/81c7ccd3c45d99c90eb9b80e6395ff5fc62ea0a2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix
new file mode 100644
index 000000000000..d4c2dae684f9
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libdevinfo";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
