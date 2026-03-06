From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] freebsd.env: init
Date: Fri, 06 Mar 2026 20:16:28 +0000
Message-ID: <497339.patch.541bd9e30939@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/541bd9e30939cfc476963d9e9555bc05d391c868
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/env.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/env.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/env.nix b/pkgs/os-specific/bsd/freebsd/pkgs/env.nix
new file mode 100644
index 000000000000..95f71a4f4722
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/env.nix
@@ -0,0 +1,12 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/env";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  MK_TESTS = "no";
+  meta.mainProgram = "env";
+}
