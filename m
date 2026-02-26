From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 3)
Date: Thu, 26 Feb 2026 20:09:40 +0000
Message-ID: <494401.c3968947919@nixpkgs.nixlore.dev>
In-Reply-To: <494401@nixpkgs.nixlore.dev>
References: <494401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494401#issuecomment-3968947919
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494401`
Commit: [`f8f8951af3c01c3ce746149480dbc5e5903a6bb7`](https://github.com/NixOS/nixpkgs/commit/f8f8951af3c01c3ce746149480dbc5e5903a6bb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8f8951af3c01c3ce746149480dbc5e5903a6bb7..pull/494401/head))
Merge: [`6be5d683f4f197fddd4060bc540e5c01d9920e4f`](https://github.com/NixOS/nixpkgs/commit/6be5d683f4f197fddd4060bc540e5c01d9920e4f)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22457062747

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
