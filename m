From: "Yuki Sireneva" <yuki.utk8g@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/rl-2611: add anthy-unicode
Date: Wed, 11 Mar 2026 13:58:40 +0000
Message-ID: <498882.patch.38e8bf3d9cf7@nixpkgs.nixlore.dev>
In-Reply-To: <498882@nixpkgs.nixlore.dev>
References: <498882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498882/commits/38e8bf3d9cf76b660716e237924b211d354c2edb
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 5e674df1f8da..42e4b4e3dcef 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -19,6 +19,8 @@
 
 - `uhttpmock` providing 0.0 ABI was removed. `uhttpmock_1_0` providing 1.0 ABI was renamed to `uhttpmock` and `uhttpmock_1_0` was kept as an alias.
 
+- `anthy` has been replaced with `anthy-unicode` as original anthy is no longer maintained. `anthy-unicode` supports XDG Base Directory specification. To enable it on existing installations, move `~/.anthy` to `$XDG_CONFIG_HOME/anthy`.
+
 - The ARMv5 Linux kernel build now uses a standard configuration and generates a standard compressed image instead of the deprecated legacy U‐Boot image format.
   `lib.systems.{examples,platforms}.{sheevaplug,pogoplug4}` have been unified into `lib.systems.examples.armv5tel-multiplatform`.
   Note that there is no official support for ARMv5 and it is not possible to build even a simple NixOS configuration out of the box.
