From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cef-binary_141_0_10: init at 141.0.10
Date: Thu, 24 Sep 2026 18:55:58 +0000
Message-ID: <566601.patch.9806a66c3bbf@nixpkgs.nixlore.dev>
In-Reply-To: <566601@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601/commits/9806a66c3bbfcde6b7bbc46240475a003c761ed3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary_141_0_10/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/ce/cef-binary_141_0_10/package.nix

diff --git a/pkgs/by-name/ce/cef-binary_141_0_10/package.nix b/pkgs/by-name/ce/cef-binary_141_0_10/package.nix
new file mode 100644
index 000000000000..125a8d20ee56
--- /dev/null
+++ b/pkgs/by-name/ce/cef-binary_141_0_10/package.nix
@@ -0,0 +1,13 @@
+{
+  cef-binary,
+}:
+
+cef-binary.override {
+  version = "141.0.10";
+  gitRevision = "1d65b0d";
+  chromiumVersion = "141.0.7390.123";
+  srcHashes = {
+    aarch64-linux = "sha256-CJGCJRIMV8UBummf6uHe8NV0Y+HWRZTKZuNB08xD30Y=";
+    x86_64-linux = "sha256-17TxfH/kbrab/2huZoh+lXVPDU+Lm6AFzFFJhnDyKN8=";
+  };
+}
