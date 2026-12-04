From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg25Minimal: init at 2.5.24
Date: Fri, 04 Dec 2026 12:06:08 +0000
Message-ID: <597475.patch.8d5a85af7d72@nixpkgs.nixlore.dev>
In-Reply-To: <597475@nixpkgs.nixlore.dev>
References: <597475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597475/commits/8d5a85af7d72a58939d4f530a3610b8117908752
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg25Minimal/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnupg25Minimal/package.nix

diff --git a/pkgs/by-name/gn/gnupg25Minimal/package.nix b/pkgs/by-name/gn/gnupg25Minimal/package.nix
new file mode 100644
index 000000000000..7d24148fa24a
--- /dev/null
+++ b/pkgs/by-name/gn/gnupg25Minimal/package.nix
@@ -0,0 +1,8 @@
+{
+  gnupg25,
+}:
+
+gnupg25.override {
+  enableMinimal = true;
+  guiSupport = false;
+}
