From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-badger: init at 1.2.0
Date: Mon, 25 Aug 2025 12:54:58 +0000
Message-ID: <436769.patch.1c0aac8ebdb3@nixpkgs.nixlore.dev>
In-Reply-To: <436769@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769/commits/1c0aac8ebdb36f05d41d84bbf0a5708d5cdc0047
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/fo/fosrl-badger/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/fo/fosrl-badger/package.nix

diff --git a/pkgs/by-name/fo/fosrl-badger/package.nix b/pkgs/by-name/fo/fosrl-badger/package.nix
new file mode 100644
index 000000000000..e9ce7e1229a9
--- /dev/null
+++ b/pkgs/by-name/fo/fosrl-badger/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchTraefikPlugin,
+}:
+
+fetchTraefikPlugin {
+  plugin = "badger";
+  owner = "fosrl";
+  version = "1.2.0";
+  hash = "sha256-j6XCWW0Z9ZWoE2CQP4oNoJ/V7jgizwsY629ZiyMxhfY=";
+
+  meta = {
+    description = "Traefik plugin that handles authentication for Pangolin resources";
+    homepage = "https://plugins.traefik.io/plugins/676da7c6eaa878daeef9c7e9/fossorial-badger";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jackr
+      sigmasquadron
+    ];
+  };
+}
