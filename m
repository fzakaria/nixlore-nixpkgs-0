From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 3)
Date: Mon, 02 Mar 2026 01:27:51 +0000
Message-ID: <494401.c3981536094@nixpkgs.nixlore.dev>
In-Reply-To: <494401@nixpkgs.nixlore.dev>
References: <494401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494401#issuecomment-3981536094
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494401`
Commit: [`89f5ef9e86c8eee6f39e4d4282f77b72c8c326a8`](https://github.com/NixOS/nixpkgs/commit/89f5ef9e86c8eee6f39e4d4282f77b72c8c326a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89f5ef9e86c8eee6f39e4d4282f77b72c8c326a8..pull/494401/head))
Merge: [`e1f11fb220c5a4029b397391c62513e681766598`](https://github.com/NixOS/nixpkgs/commit/e1f11fb220c5a4029b397391c62513e681766598)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22556390394

---
### `x86_64-linux`

  :x: 1 package failed to build:

- documenso

  :white_check_mark: 18 packages built:

- ghostfolio
- linkwarden
- overlayed
- parca
- pgrok
- pgrok.server
- piped
- porn-vault
- prisma_6
- rmfakecloud
- rquickshare
- rsshub
- siyuan
- slimevr
- stylelint-lsp
- synchrony
- syncyomi
- tabby-agent

---

Error logs: `x86_64-linux`

documenso
<pre>Validating consistency between /build/source/package-lock.json and /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/ajv failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
