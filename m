From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mount_fusefs: init
Date: Tue, 13 Oct 2026 16:33:02 +0000
Message-ID: <573653.patch.bf5bfdd70ecf@nixpkgs.nixlore.dev>
In-Reply-To: <573653@nixpkgs.nixlore.dev>
References: <573653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573653/commits/bf5bfdd70ecfda2998435ceb4598f1d206be9ed3
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mount_fusefs.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/mount_fusefs.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_fusefs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_fusefs.nix
new file mode 100644
index 000000000000..aee44051761f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_fusefs.nix
@@ -0,0 +1,6 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/mount_fusefs";
+}
