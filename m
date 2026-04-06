From: "Zane Weissman" <zweissman@wpi.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtinfo5: init at 5.9
Date: Mon, 06 Apr 2026 19:56:12 +0000
Message-ID: <507359.patch.56f5b2400cfb@nixpkgs.nixlore.dev>
In-Reply-To: <507359@nixpkgs.nixlore.dev>
References: <507359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507359/commits/56f5b2400cfb4ce1495a85b1dba40ad9c310e22e
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtinfo5/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/li/libtinfo5/package.nix

diff --git a/pkgs/by-name/li/libtinfo5/package.nix b/pkgs/by-name/li/libtinfo5/package.nix
new file mode 100644
index 000000000000..eb5a74d1e17b
--- /dev/null
+++ b/pkgs/by-name/li/libtinfo5/package.nix
@@ -0,0 +1,8 @@
+{
+  ncurses5,
+}:
+
+ncurses5.override {
+  unicodeSupport = false;
+  withTermlib = true;
+}
