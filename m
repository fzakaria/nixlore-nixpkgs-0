From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] freebsd.backlight: init
Date: Fri, 06 Mar 2026 20:16:21 +0000
Message-ID: <497339.patch.4791b9919b2e@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/4791b9919b2e47c6bc7df783b02019f3743a48da
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/backlight.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/backlight.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/backlight.nix b/pkgs/os-specific/bsd/freebsd/pkgs/backlight.nix
new file mode 100644
index 000000000000..365b47f0e767
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/backlight.nix
@@ -0,0 +1,13 @@
+{
+  mkDerivation,
+  libcapsicum,
+  libcasper,
+}:
+mkDerivation {
+  path = "usr.bin/backlight";
+
+  buildInputs = [
+    libcapsicum
+    libcasper
+  ];
+}
