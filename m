From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] freebsd.powerd: init
Date: Fri, 06 Mar 2026 20:16:16 +0000
Message-ID: <497339.patch.feb9df08ed12@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/feb9df08ed12fe8472deb3ed1e68e18b36f04d4f
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/powerd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/powerd.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/powerd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/powerd.nix
new file mode 100644
index 000000000000..4588ff828925
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/powerd.nix
@@ -0,0 +1,11 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.sbin/powerd";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  meta.mainProgram = "powerd";
+}
