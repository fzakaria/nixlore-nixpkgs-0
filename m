From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.close-and-restore-tab: init at 0-unstable-2026-04-22
Date: Tue, 28 Apr 2026 03:09:16 +0000
Message-ID: <514301.patch.ceb41efbfaf9@nixpkgs.nixlore.dev>
In-Reply-To: <514301@nixpkgs.nixlore.dev>
References: <514301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514301/commits/ceb41efbfaf98d4eebca606d62d41dce2a6dc1bc
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/close-and-restore-tab/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
new file mode 100644
index 000000000000..5bb425b0d2cb
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/close-and-restore-tab/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "close-and-restore-tab.yazi";
+  version = "0-unstable-2026-04-22";
+
+  src = fetchFromGitHub {
+    owner = "MasouShizuka";
+    repo = "close-and-restore-tab.yazi";
+    rev = "5047217e59f9c2f4aa5ae15baa92df7b3f724e67";
+    hash = "sha256-bsx6HVdB2CcKXQG+tGxY2T8Ys8TluIe6xWHhOhv4L4I=";
+  };
+
+  meta = {
+    description = "A Yazi plugin that adds the functionality to close and restore tab";
+    homepage = "https://github.com/MasouShizuka/close-and-restore-tab.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+  };
+}
