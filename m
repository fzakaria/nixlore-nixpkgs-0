From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] freebsd.devmatch: init
Date: Fri, 06 Mar 2026 20:16:27 +0000
Message-ID: <497339.patch.faf6debc2c5b@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/faf6debc2c5b21c0ac92c999516d587edffb45a4
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/devmatch.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/devmatch.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/devmatch.nix b/pkgs/os-specific/bsd/freebsd/pkgs/devmatch.nix
new file mode 100644
index 000000000000..2867821b25ca
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/devmatch.nix
@@ -0,0 +1,14 @@
+{
+  mkDerivation,
+  libdevinfo,
+}:
+mkDerivation {
+  path = "sbin/devmatch";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  buildInputs = [
+    libdevinfo
+  ];
+}
