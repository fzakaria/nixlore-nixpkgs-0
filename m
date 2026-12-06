From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pantheon.elementary-settings-daemon: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:00:40 +0000
Message-ID: <598333.patch.9a98d68aaea4@nixpkgs.nixlore.dev>
In-Reply-To: <598333@nixpkgs.nixlore.dev>
References: <598333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598333/commits/9a98d68aaea43dde3d796d8091a5da4b5a9ccb26
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/services/elementary-settings-daemon/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index c94fd0ef3345..853981a6edb7 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-npHSj+Zq0fqWVjr5kl/C96gfziLMNOeXxCUgxFGht/s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
