From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fosrl-badger: init at 1.2.0
Date: Tue, 26 Aug 2025 10:15:18 +0000
Message-ID: <437073.patch.23c805c396ba@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/23c805c396ba2685327df5a2784a1756b3c70a57
X-GitHub-Login: SigmaSquadron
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
