From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] freebsd.vidcontrol: init
Date: Sun, 07 Dec 2025 05:38:52 +0000
Message-ID: <468621.patch.220056681b4c@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/220056681b4c02aaf87b6358ddbf9ab0dc2e3603
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
new file mode 100644
index 000000000000..45d70b5fc35e
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.sbin/vidcontrol";
+
+  meta.mainProgram = "vidcontrol";
+  meta.platorms = lib.platforms.freebsd;
+}
