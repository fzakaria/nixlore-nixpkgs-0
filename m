From: "vomba" <hani.harzallah@elastisys.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/release-notes: document Helm 4 secrets plugins
Date: Sat, 08 Aug 2026 09:19:24 +0000
Message-ID: <550436.patch.c1bcf23a94ba@nixpkgs.nixlore.dev>
In-Reply-To: <550436@nixpkgs.nixlore.dev>
References: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436/commits/c1bcf23a94ba31355c4cd4eedd1e28ffaaa91129
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain which additional plugins wrapHelm needs for secrets:// values and --evaluate-templates.

Assisted-by: omp / OpenAI GPT-6.1-sol (openai-codex/gpt-6.1-sol)
---
 doc/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 627d57573989..5535c2e1a704 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -149,6 +149,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `kubernetes-helmPlugins` now provides `helm-secrets-getter` for `secrets://` values and `helm-secrets-post-renderer` for `--evaluate-templates` with Helm 4.
+  Include these plugins alongside `helm-secrets` in `wrapHelm`'s `plugins` list to enable both capabilities.
+
 - `super-productivity` has been updated. The binary has been renamed from `super-productivity` to `superproductivity`. A symlink from the old name is provided for backward compatibility.
 
 - `buildFHSEnv`, `appimageTools.wrapAppImage`, and `appimageTools.wrapType2` now support the `finalAttrs` pattern. When using `wrapAppImage`, it is now recommended to pass the extracted AppImage to the `contents` attribute (instead of `src`), to avoid shadowing `src`. Passing the extracted contents to `src` is now deprecated and will be removed in a future release.
