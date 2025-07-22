From: "vssukharev" <sugharevmail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPackages.custom-shell: init
Date: Tue, 22 Jul 2025 08:36:42 +0000
Message-ID: <427386.patch.7318299bad61@nixpkgs.nixlore.dev>
In-Reply-To: <427386@nixpkgs.nixlore.dev>
References: <427386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427386/commits/7318299bad612cfe052519a92a899fd83b5034ef
X-GitHub-Login: vssukharev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/custom-shell/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/custom-shell/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/custom-shell/default.nix b/pkgs/by-name/ya/yazi/plugins/custom-shell/default.nix
new file mode 100644
index 000000000000..2e72fc904b30
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/custom-shell/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "custom-shell.yazi";
+  version = "1-unstable-2025-01-07";
+
+  src = fetchFromGitHub {
+    owner = "AnirudhG07";
+    repo = "custom-shell.yazi";
+    rev = "b04213d2f4ca6079bef37491be07860baa8264b9";
+    hash = "sha256-hJVFZvcHgcjmcwUUGs1Q668KjeLSCEVuAhAD1A8ZM90=";
+  };
+
+  meta = {
+    description = "Gives comprehensive shell integration";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [];
+  };
+}
