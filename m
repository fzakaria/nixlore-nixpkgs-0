From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] shelfmark-full: init at 1.2.1
Date: Wed, 01 Apr 2026 21:20:14 +0000
Message-ID: <505822.patch.4c35227a39ef@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/4c35227a39ef0f95876497a994e492920cb40bc4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just shelfmark with the withInternalBypasser flag set to true
---
 pkgs/by-name/sh/shelfmark-full/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/by-name/sh/shelfmark-full/package.nix

diff --git a/pkgs/by-name/sh/shelfmark-full/package.nix b/pkgs/by-name/sh/shelfmark-full/package.nix
new file mode 100644
index 000000000000..8c4bddfa4db9
--- /dev/null
+++ b/pkgs/by-name/sh/shelfmark-full/package.nix
@@ -0,0 +1,6 @@
+{
+  shelfmark,
+}:
+shelfmark.override {
+  withInternalBypasser = true;
+}
