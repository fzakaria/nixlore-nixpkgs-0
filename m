From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] d2Minimal: init
Date: Sun, 30 Aug 2026 14:44:03 +0000
Message-ID: <558066.patch.b0c5650a8f55@nixpkgs.nixlore.dev>
In-Reply-To: <558066@nixpkgs.nixlore.dev>
References: <558066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558066/commits/b0c5650a8f5567a28e39db413e6fed9e6777f9f8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2Minimal/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/by-name/d2/d2Minimal/package.nix

diff --git a/pkgs/by-name/d2/d2Minimal/package.nix b/pkgs/by-name/d2/d2Minimal/package.nix
new file mode 100644
index 000000000000..4c2c1dffd5a5
--- /dev/null
+++ b/pkgs/by-name/d2/d2Minimal/package.nix
@@ -0,0 +1,6 @@
+{
+  d2,
+}:
+d2.override {
+  withImageSupport = false;
+}
