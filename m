From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] luaPackages: add .editorconfig for generated-packages.nix
Date: Thu, 19 Mar 2026 19:39:54 +0000
Message-ID: <501400.patch.db28443b8822@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400/commits/db28443b882233e0fa261f06259daa36196171fd
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated-packages.nix now contains longDescription generated from the
lua rockspecs. We have little control over the description written by
authors, so they contain tabs and trailing spaces that trigger
editorconfig errors.
Ignore them.

bump
---
 pkgs/development/lua-modules/.editorconfig | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/development/lua-modules/.editorconfig

diff --git a/pkgs/development/lua-modules/.editorconfig b/pkgs/development/lua-modules/.editorconfig
new file mode 100644
index 000000000000..7a4cbee6f316
--- /dev/null
+++ b/pkgs/development/lua-modules/.editorconfig
@@ -0,0 +1,4 @@
+[generated-packages.nix]
+charset = unset
+indent_style = unset
+trim_trailing_whitespace = unset
