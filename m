From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 361 -> 362
Date: Wed, 20 May 2026 22:29:45 +0000
Message-ID: <522264.c4503148591@nixpkgs.nixlore.dev>
In-Reply-To: <522264@nixpkgs.nixlore.dev>
References: <522264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522264#issuecomment-4503148591
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522264 --package cockpit-podman --package cockpit-zfs --package cockpit-files --package nixosTests.cockpit --package cockpit --package cockpit-machines`
Commit: `66b0fd88b4065fa5f67bc2606dacdfacd091dec7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cockpit-zfs

  :white_check_mark: 1 test built:

- nixosTests.cockpit

  :white_check_mark: 4 packages built:

- cockpit
- cockpit-files
- cockpit-machines
- cockpit-podman

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cockpit-zfs

  :white_check_mark: 1 test built:

- nixosTests.cockpit

  :white_check_mark: 4 packages built:

- cockpit
- cockpit-files
- cockpit-machines
- cockpit-podman

---

cockpit-zfs
<pre>[@45drives/houston-common-ui]: transforming...
[@45drives/houston-common-ui]: ✓ 80 modules transformed.
[@45drives/houston-common-ui]: ✗ Build failed in 773ms
[@45drives/houston-common-ui]: error during build:
[@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
[@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/ToggleSwitchGroup.vue?vue&amp;type=style&amp;index=0&amp;scoped=d0239fb3&amp;lang.css:undefined:NaN
[@45drives/houston-common-ui]:     at getTailwindConfig (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:69:34)
[@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
[@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/processTailwindFeatures.js:46:11
[@45drives/houston-common-ui]:     at plugins (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/plugin.js:38:69)
[@45drives/houston-common-ui]:     at LazyResult.runOnRoot (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:361:16)
[@45drives/houston-common-ui]:     at LazyResult.runAsync (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:290:26)
[@45drives/houston-common-ui]:     at async runPostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43824:21)
[@45drives/houston-common-ui]:     at async compilePostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43794:18)
[@45drives/houston-common-ui]:     at async compileCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43649:27)
[@45drives/houston-common-ui]:     at async Object.handler (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:42965:11)
[@45drives/houston-common-ui]: Process exited (exit code 1), completed in 1s 816ms
The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can&#x27;t satisfy the dependency graph
Failed with errors in 6s 393ms</pre>

---

cockpit-zfs
<pre>[@45drives/houston-common-ui]: transforming...
[@45drives/houston-common-ui]: ✓ 80 modules transformed.
[@45drives/houston-common-ui]: ✗ Build failed in 949ms
[@45drives/houston-common-ui]: error during build:
[@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
[@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/ToggleSwitchGroup.vue?vue&amp;type=style&amp;index=0&amp;scoped=d0239fb3&amp;lang.css:undefined:NaN
[@45drives/houston-common-ui]:     at getTailwindConfig (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:69:34)
[@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
[@45drives/houston-common-ui]:     at file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/processTailwindFeatures.js:46:11
[@45drives/houston-common-ui]:     at plugins (file:///build/source/.yarn/cache/tailwindcss-npm-3.4.17-403059edc1-cc42c6e7fd.zip/node_modules/tailwindcss/lib/plugin.js:38:69)
[@45drives/houston-common-ui]:     at LazyResult.runOnRoot (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:361:16)
[@45drives/houston-common-ui]:     at LazyResult.runAsync (file:///build/source/.yarn/cache/postcss-npm-8.5.6-e7f126c6f3-5127cc7c91.zip/node_modules/postcss/lib/lazy-result.js:290:26)
[@45drives/houston-common-ui]:     at async runPostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43824:21)
[@45drives/houston-common-ui]:     at async compilePostCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43794:18)
[@45drives/houston-common-ui]:     at async compileCSS (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:43649:27)
[@45drives/houston-common-ui]:     at async Object.handler (file:///build/source/.yarn/__virtual__/vite-virtual-4da58ae99b/0/cache/vite-npm-6.3.5-244c1b4d55-df70201659.zip/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:42965:11)
[@45drives/houston-common-ui]: Process exited (exit code 1), completed in 1s 741ms
The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can&#x27;t satisfy the dependency graph
Failed with errors in 8s 11ms</pre>
