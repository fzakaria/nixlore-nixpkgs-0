From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] freebsd.sort: init
Date: Fri, 06 Mar 2026 20:16:34 +0000
Message-ID: <497339.patch.b56107b27ccf@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/b56107b27ccfe27d0670f38efe7b3e49b5ff3111
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/sort.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/sort.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sort.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sort.nix
new file mode 100644
index 000000000000..4eddbf9b79b0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sort.nix
@@ -0,0 +1,12 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/sort";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  MK_TESTS = "no";
+  meta.mainProgram = "sort";
+}
