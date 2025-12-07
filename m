From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] freebsd.libusbhid: init
Date: Sun, 07 Dec 2025 05:39:09 +0000
Message-ID: <468621.patch.a62eb18eb305@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/a62eb18eb30521a6d9d50a0a5123d0b132dcecb6
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix
new file mode 100644
index 000000000000..62e1e70eb69b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libusbhid";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
