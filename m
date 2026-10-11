From: "ibbem" <ibbem@ibbem.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-git-helper: document breaking changes
Date: Sun, 11 Oct 2026 12:35:47 +0000
Message-ID: <572796.patch.df967f7ab8a3@nixpkgs.nixlore.dev>
In-Reply-To: <572796@nixpkgs.nixlore.dev>
References: <572796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572796/commits/df967f7ab8a385d6f39788f0180d8232705d987d
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual update was committed in
307de257e0dc4e2d79e48792c071ec6f0699f15e
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b0e6bbab75b6..aed3f73ac353 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -206,6 +206,8 @@
 
 - `katex` has been updated from 0.16 to 0.18 and has introduced breaking changes.  See upstream changelog for details: [0.17.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.17.0), [0.18.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.18.0).
 
+- `pass-git-helper` has been updated to `5.x.x` which has introduced some breaking changes. See [upstream changelog](https://github.com/languitar/pass-git-helper/releases/tag/v5.0.0) for details.
+
 - `keycloak` was updated to >= 26.7.0 and includes some breaking internal (API) changes. See the [upstream migration guide](https://www.keycloak.org/docs/latest/upgrading/#migrating-to-26-7-0) for more information.
 
 - `pdfium` is now built from source instead of packaging prebuilt binaries. `pdfium-binaries` has been renamed to `pdfium`, and `pdfium-binaries-v8` has been removed.
