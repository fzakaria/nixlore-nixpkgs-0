From: "Zane Weissman" <zweissman@wpi.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtinfo6: init at 6.6
Date: Mon, 06 Apr 2026 19:56:13 +0000
Message-ID: <507359.patch.2986882eb46a@nixpkgs.nixlore.dev>
In-Reply-To: <507359@nixpkgs.nixlore.dev>
References: <507359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507359/commits/2986882eb46a6ce3d0dbcc1a17def6959d4a9419
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtinfo6/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/li/libtinfo6/package.nix

diff --git a/pkgs/by-name/li/libtinfo6/package.nix b/pkgs/by-name/li/libtinfo6/package.nix
new file mode 100644
index 000000000000..0fc908862b2d
--- /dev/null
+++ b/pkgs/by-name/li/libtinfo6/package.nix
@@ -0,0 +1,8 @@
+{
+  ncurses6,
+}:
+
+ncurses6.override {
+  unicodeSupport = false;
+  withTermlib = true;
+}
