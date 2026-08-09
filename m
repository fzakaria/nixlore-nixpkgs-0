From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/javascript: Update the description of the pnpm flags
Date: Sun, 09 Aug 2026 19:06:47 +0000
Message-ID: <550875.patch.5f7e59dca1c9@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875/commits/5f7e59dca1c924b2394c3cb6fe369390e73c31c7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index ed1cf59945ac..bd0f09439a8f 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -381,7 +381,7 @@ Available options:
 
 - `pnpmBuildScript`: select which script from `package.json` to run. Defaults to `build`.
 - `pnpmBuildFlags`: array of flags to pass to the build script.
-- `pnpmFlags`: currently the same as `pnpmBuildFlags`, but might be used by other hooks in the future.
+- `pnpmFlags`: array of flags passed to all invocations of pnpm itself.
 - `dontPnpmBuild`: disable this hook from running automatically. The hook can still be invoked manually.
 
 Both [`pnpmRoot`](#javascript-pnpm-sourceRoot) and [`pnpmWorkspaces`](#javascript-pnpm-workspaces) are honored by this hook.
