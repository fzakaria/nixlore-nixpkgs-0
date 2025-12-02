From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdktf-cli: disable versionCheckHook on darwin
Date: Tue, 02 Dec 2025 14:06:46 +0000
Message-ID: <465947.c3602244651@nixpkgs.nixlore.dev>
In-Reply-To: <465947@nixpkgs.nixlore.dev>
References: <465947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465947#issuecomment-3602244651
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465947 -p cdktf-cli.passthru.tests`
Commit: [`9cd61a47a9cb7f26e45c55058d1a0316c3a2132e`](https://github.com/NixOS/nixpkgs/commit/9cd61a47a9cb7f26e45c55058d1a0316c3a2132e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cd61a47a9cb7f26e45c55058d1a0316c3a2132e..pull/465947/head))
Merge: [`57625fdd65b1d00c22e664c35c3d38c228a2656c`](https://github.com/NixOS/nixpkgs/commit/57625fdd65b1d00c22e664c35c3d38c228a2656c)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19860969661

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cdktf-cli.passthru.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cdktf-cli.passthru.tests.version

---

Error logs: `aarch64-darwin`

cdktf-cli.passthru.tests.version
<pre>

Error: EPERM: operation not permitted, mkdir &#x27;/homeless-shelter&#x27;
    at Object.mkdirSync (node:fs:1363:26)
    at Lm ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2:7020)
    at Lm ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2:7104)
    at Object.Lm ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:2:7104)
    at i2e ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:75:1546)
    at Object.&lt;anonymous&gt; ({{storeDir}}/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js:75:1631)
    at Module._compile (node:internal/modules/cjs/loader:1706:14)
    at Object..js (node:internal/modules/cjs/loader:1839:10)
    at Module.load (node:internal/modules/cjs/loader:1441:32)
    at Function._load (node:internal/modules/cjs/loader:1263:12) {
  errno: -1,
  code: &#x27;EPERM&#x27;,
  syscall: &#x27;mkdir&#x27;,
  path: &#x27;/homeless-shelter&#x27;
}

Node.js v22.21.1</pre>
