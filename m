From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rmlint-gui: init
Date: Tue, 09 Jun 2026 14:19:26 +0000
Message-ID: <529961.patch.a2ad2874c186@nixpkgs.nixlore.dev>
In-Reply-To: <529961@nixpkgs.nixlore.dev>
References: <529961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529961/commits/a2ad2874c186f963852486d25ad442b856eb4c6c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint-gui/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmlint-gui/package.nix

diff --git a/pkgs/by-name/rm/rmlint-gui/package.nix b/pkgs/by-name/rm/rmlint-gui/package.nix
new file mode 100644
index 000000000000..3c800efb46b5
--- /dev/null
+++ b/pkgs/by-name/rm/rmlint-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  rmlint,
+  ...
+}@args:
+
+rmlint.override (
+  {
+    withGui = true;
+  }
+  // removeAttrs args [ "rmlint" ]
+)
