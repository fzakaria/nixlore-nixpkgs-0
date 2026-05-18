From: "es-sai-fi" <athousandheavenlycats@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.kanagawa: init at 0-unstable-2026-01-02
Date: Mon, 18 May 2026 04:14:19 +0000
Message-ID: <521433.patch.0d955296a04c@nixpkgs.nixlore.dev>
In-Reply-To: <521433@nixpkgs.nixlore.dev>
References: <521433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521433/commits/0d955296a04c029a65b329a20f253492fc409343
X-GitHub-Login: es-sai-fi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/kanagawa/default.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix b/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
new file mode 100644
index 000000000000..4fc25212cfc2
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "kanagawa.yazi";
+  version = "0-unstable-2026-01-02";
+
+  src = fetchFromGitHub {
+    owner = "dangooddd";
+    repo = "kanagawa.yazi";
+    rev = "04985d12842b06bdb3ad5f1b3d7abc631059b7f5";
+    hash = "sha256-Yz0zRVzmgbrk0m7OkItxIK6W0WkPze/t09pWFgziNrw=";
+  };
+
+  meta = {
+    description = "Kanagawa theme for Yazi";
+    homepage = "https://github.com/dangooddd/kanagawa.yazi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.es-sai-fi ];
+  };
+}
