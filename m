From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geoblock: init at 0.3.3
Date: Sat, 04 Oct 2025 10:55:12 +0000
Message-ID: <448514.patch.fff6fe933cfc@nixpkgs.nixlore.dev>
In-Reply-To: <448514@nixpkgs.nixlore.dev>
References: <448514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448514/commits/fff6fe933cfc60394b2fe6fe1b42a08b75376b46
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoblock/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/ge/geoblock/package.nix

diff --git a/pkgs/by-name/ge/geoblock/package.nix b/pkgs/by-name/ge/geoblock/package.nix
new file mode 100644
index 000000000000..3ddf35825c90
--- /dev/null
+++ b/pkgs/by-name/ge/geoblock/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchTraefikPlugin,
+}:
+
+fetchTraefikPlugin {
+  plugin = "geoblock";
+  owner = "PascalMinder";
+  version = "0.3.3";
+  hash = "sha256-gLhihjsBJEKGzpIwWzu/zmvLJbqnqXsF8ZiJWWKwDIA=";
+
+  meta = {
+    description = "Traefik plugin that handles ";
+    homepage = "https://plugins.traefik.io/plugins/62d6ce04832ba9805374d62c/geo-block";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jackr
+      sigmasquadron
+    ];
+  };
+}
