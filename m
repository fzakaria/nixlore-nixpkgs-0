From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] Docs: mention the specific module examples
Date: Sun, 03 Aug 2025 13:21:23 +0000
Message-ID: <430636.patch.76cf47fb3d14@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/76cf47fb3d14e0bb0642a8ae0bcfd8e9d717515b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/src/README.md       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
index d1e78f460d37..7a45927179a6 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
@@ -135,6 +135,17 @@ listed in the *show* phase, and may run jobs if listed in the
 *exec*  phase) and a Python job module (no UI, runs in the *exec*
 phase).
 
+- [filekeeper](modules/filekeeper/CMakeLists.txt) is a C++ **job** module
+  to copy files from the host (live) system to the target system at
+  the end of installation, like logfiles. (This module is made obsolete
+  by the *preservefiles* module included with Calamares proper)
+- [freebsddisk](modules/freebsddisk/CMakeLists.txt) is a C++ **view**
+  module with a QML-based UI. It has no actual functionality, and serves
+  as a test that view modules can be built out-of-tree.
+- [slowpython](modules/slowpython/module.desc) is a Python **job**
+  module that just serves to slow down an installation by delaying
+  a configurable (default 30 seconds) amount of time.
+
 ### CMake Preparation
 
 The single macro `calamares_add_module_subdirectory()`
