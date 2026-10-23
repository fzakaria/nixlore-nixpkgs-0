From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.43.2 -> 1.55.0
Date: Fri, 23 Oct 2026 07:17:03 +0000
Message-ID: <538856.c6359641413@nixpkgs.nixlore.dev>
In-Reply-To: <538856@nixpkgs.nixlore.dev>
References: <538856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538856#issuecomment-6359641413
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538856`
Commit: `d7dc0da6d5ce2acc87af1056f40105789be06193`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- stripe-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- stripe-cli

---

stripe-cli
<pre>ok  	github.com/stripe/stripe-cli/pkg/docs/spinner	0.063s
ok  	github.com/stripe/stripe-cli/pkg/docs/tui	0.811s
ok  	github.com/stripe/stripe-cli/pkg/errorcategory	0.009s
ok  	github.com/stripe/stripe-cli/pkg/fixtures	0.186s
ok  	github.com/stripe/stripe-cli/pkg/fsutil	0.011s
ok  	github.com/stripe/stripe-cli/pkg/gen	0.011s
ok  	github.com/stripe/stripe-cli/pkg/git	0.010s
ok  	github.com/stripe/stripe-cli/pkg/installmethod	0.017s
ok  	github.com/stripe/stripe-cli/pkg/keyring	0.050s
ok  	github.com/stripe/stripe-cli/pkg/login	3.267s
ok  	github.com/stripe/stripe-cli/pkg/login/acct	0.013s
ok  	github.com/stripe/stripe-cli/pkg/login/keys	0.034s
ok  	github.com/stripe/stripe-cli/pkg/logout	0.063s
ok  	github.com/stripe/stripe-cli/pkg/logtailing	6.020s
ok  	github.com/stripe/stripe-cli/pkg/open	0.008s
ok  	github.com/stripe/stripe-cli/pkg/parsers	0.014s
# github.com/stripe/stripe-cli/pkg/plugins [github.com/stripe/stripe-cli/pkg/plugins.test]
pkg/plugins/dependencies_test.go:525:19: undefined: runAutoUpgradeResolution
FAIL	github.com/stripe/stripe-cli/pkg/plugins [build failed]
FAIL</pre>
