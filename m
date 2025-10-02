From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stripe-cli: 1.30.0 -> 1.31.0, maintenance
Date: Thu, 02 Oct 2025 17:05:52 +0000
Message-ID: <448032.c3362202659@nixpkgs.nixlore.dev>
In-Reply-To: <448032@nixpkgs.nixlore.dev>
References: <448032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448032#issuecomment-3362202659
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448032`
Commit: [`2192aede95522f4484ac78405505254a03f99326`](https://github.com/NixOS/nixpkgs/commit/2192aede95522f4484ac78405505254a03f99326) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2192aede95522f4484ac78405505254a03f99326..pull/448032/head))
Merge: [`d5013ae03184d6ea84973aaa17486915e9382ea6`](https://github.com/NixOS/nixpkgs/commit/d5013ae03184d6ea84973aaa17486915e9382ea6)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18199712236

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `aarch64-linux`

stripe-cli
<pre>        	Error Trace:	/build/source/pkg/plugins/plugin_test.go:90
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;Could not locate a valid checksum for appA version 0.0.1&quot;}
        	Test:       	TestInstallCleansOtherVersionsOfPlugin
installing &#x27;appA&#x27; v2.0.1...
could not install plugin &#x27;appA&#x27;: Could not locate a valid checksum for appA version 2.0.1
--- FAIL: TestInstallDoesNotCleanIfInstallFails (0.00s)
    plugin_test.go:119:
        	Error Trace:	/build/source/pkg/plugins/plugin_test.go:119
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;Could not locate a valid checksum for appA version 2.0.1&quot;}
        	Test:       	TestInstallDoesNotCleanIfInstallFails
installing &#x27;appA&#x27; v2.0.1...
could not install plugin &#x27;appA&#x27;: Could not locate a valid checksum for appA version 2.0.1
--- FAIL: TestUninstall (0.00s)
    plugin_test.go:146:
        	Error Trace:	/build/source/pkg/plugins/plugin_test.go:146
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;Could not locate a valid checksum for appA version 2.0.1&quot;}
        	Test:       	TestUninstall
FAIL
FAIL	github.com/stripe/stripe-cli/pkg/plugins	0.022s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- stripe-cli
