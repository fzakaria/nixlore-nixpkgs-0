From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pantheon.granite: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:00:36 +0000
Message-ID: <598333.patch.ed0c276a48c5@nixpkgs.nixlore.dev>
In-Reply-To: <598333@nixpkgs.nixlore.dev>
References: <598333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598333/commits/ed0c276a48c52f238e5b7fae70e44ce680ca07c8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/libraries/granite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/libraries/granite/default.nix b/pkgs/desktops/pantheon/libraries/granite/default.nix
index 77a1b1844172..07cc819dbf74 100644
--- a/pkgs/desktops/pantheon/libraries/granite/default.nix
+++ b/pkgs/desktops/pantheon/libraries/granite/default.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-WM0Wo9giVP5pkMFaPCHsMfnAP6xD71zg6QLCYV6lmkY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
