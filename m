From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.18.0 -> 10.18.2
Date: Fri, 10 Oct 2025 10:19:29 +0000
Message-ID: <450550.c3389227601@nixpkgs.nixlore.dev>
In-Reply-To: <450550@nixpkgs.nixlore.dev>
References: <450550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450550#issuecomment-3389227601
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450550 -p memos`
Commit: [`7b2d5c7f7b5a637203ffeca79f2f52780cb875b5`](https://github.com/NixOS/nixpkgs/commit/7b2d5c7f7b5a637203ffeca79f2f52780cb875b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b2d5c7f7b5a637203ffeca79f2f52780cb875b5..pull/450550/head))
Merge: [`aec14246ffd908c2f35ca87ac0363a94a4e61136`](https://github.com/NixOS/nixpkgs/commit/aec14246ffd908c2f35ca87ac0363a94a4e61136)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/18403202495

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450550-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/az11nsizd9hrpz5pp9ylpjp06wcpai90-memos-0.25.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450550-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/zqm6m3y3zsj6a4r0jqn32nc24qzxv16c-memos-0.25.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- memos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- memos

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- memos

---

Error logs: `x86_64-darwin`

memos
<pre>Building subPackage ./server/runner/s3presign
Building subPackage ./store
Building subPackage ./store/cache
Building subPackage ./store/db
Building subPackage ./store/db/mysql
Building subPackage ./store/db/postgres
Building subPackage ./store/db/sqlite
Building subPackage ./store/test
buildPhase completed in 3 minutes 31 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/usememos/memos/internal/base	0.438s
ok  	github.com/usememos/memos/internal/util	0.442s
ok  	github.com/usememos/memos/internal/version	0.399s
ok  	github.com/usememos/memos/plugin/cron	39.784s
--- FAIL: TestGetHTMLMetaForInternal (0.01s)
    html_meta_test.go:30: Expected error for resolved internal IP, got failed to resolve hostname: lookup localhost: no such host
FAIL
FAIL	github.com/usememos/memos/plugin/httpgetter	0.491s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- memos

---

Error logs: `aarch64-darwin`

memos
<pre>Building subPackage ./server/runner/s3presign
Building subPackage ./store
Building subPackage ./store/cache
Building subPackage ./store/db
Building subPackage ./store/db/mysql
Building subPackage ./store/db/postgres
Building subPackage ./store/db/sqlite
Building subPackage ./store/test
buildPhase completed in 1 minutes 16 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/usememos/memos/internal/base	0.006s
ok  	github.com/usememos/memos/internal/util	0.006s
ok  	github.com/usememos/memos/internal/version	0.014s
ok  	github.com/usememos/memos/plugin/cron	39.456s
--- FAIL: TestGetHTMLMetaForInternal (0.00s)
    html_meta_test.go:30: Expected error for resolved internal IP, got failed to resolve hostname: lookup localhost: no such host
FAIL
FAIL	github.com/usememos/memos/plugin/httpgetter	0.018s
FAIL</pre>
