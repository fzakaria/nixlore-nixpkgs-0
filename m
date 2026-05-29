From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-machines: 352 -> 353
Date: Fri, 29 May 2026 08:35:40 +0000
Message-ID: <525105.c4572659714@nixpkgs.nixlore.dev>
In-Reply-To: <525105@nixpkgs.nixlore.dev>
References: <525105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525105#issuecomment-4572659714
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525105 --package cockpit-podman --package nixosTests.cockpit --package cockpit --package cockpit-files --package cockpit-zfs --package cockpit-machines`
Commit: `1fa74cedc2e1ab45ad9e236aaba03cb13cea8b4e`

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

  :x: 2 packages failed to build:

- cockpit-zfs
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
[@45drives/houston-common-ui]: ✗ Build failed in 874ms
[@45drives/houston-common-ui]: error during build:
[@45drives/houston-common-ui]: [vite:css] [postcss] Cannot convert undefined or null to object
[@45drives/houston-common-ui]: file: /build/source/houston-common/houston-common-ui/lib/components/CenteredCardColumn.vue?vue&amp;type=style&amp;index=0&amp;scoped=433dd0e7&amp;lang.css:undefined:NaN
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
[@45drives/houston-common-ui]: Process exited (exit code 1), completed in 1s 909ms
The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can&#x27;t satisfy the dependency graph
Failed with errors in 7s 237ms</pre>

---

cockpit-zfs
<pre>[@45drives/houston-common-ui]: transforming...
[@45drives/houston-common-ui]: ✓ 75 modules transformed.
[@45drives/houston-common-ui]: ✗ Build failed in 1.59s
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
[@45drives/houston-common-ui]: Process exited (exit code 1), completed in 2s 721ms
The command failed in workspace @45drives/houston-common-ui@workspace:houston-common/houston-common-ui with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can&#x27;t satisfy the dependency graph
Failed with errors in 15s 694ms</pre>

nixosTests.cockpit
<pre>client #     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
client #   File &quot;/run/current-system/sw/bin/selenium-script&quot;, line 36, in wait_title_contains
client #     wait.until(EC.title_contains(title))
client #     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
client #   File &quot;/nix/store/pny569ls2ds49hy7i5fq7icw7lzjpbhy-python3-3.13.13-env/lib/python3.13/site-packages/selenium/webdriver/support/wait.py&quot;, line 121, in until
client #     raise TimeoutException(message, screen, stacktrace)
client # selenium.common.exceptions.TimeoutException: Message:
client #
client: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 8, in &lt;module&gt;
!!!     client.succeed(&#x27;PYTHONUNBUFFERED=1 selenium-script&#x27;)
!!!
!!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 selenium-script` failed (exit code 1)
cleanup
kill QemuMachine (pid 14)
client # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 15)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.08 seconds)</pre>
