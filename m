From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.16.11 -> 0.16.12
Date: Sat, 06 Dec 2025 18:19:28 +0000
Message-ID: <468332.c3620860403@nixpkgs.nixlore.dev>
In-Reply-To: <468332@nixpkgs.nixlore.dev>
References: <468332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468332#issuecomment-3620860403
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468332`
Commit: [`f604f38850372a501a341099baa6f343089681d0`](https://github.com/NixOS/nixpkgs/commit/f604f38850372a501a341099baa6f343089681d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f604f38850372a501a341099baa6f343089681d0..pull/468332/head))
Merge: [`59434bbbf324d234fcc530a1fe576e9c39cc4a74`](https://github.com/NixOS/nixpkgs/commit/59434bbbf324d234fcc530a1fe576e9c39cc4a74)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/19992333218

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vicinae

---

Error logs: `x86_64-linux`

vicinae
<pre>4447d4457
&lt; 			&quot;peer&quot;: true,
7906d7915
&lt; 			&quot;peer&quot;: true,
8332d8340
&lt; 			&quot;peer&quot;: true,
8984d8991
&lt; 			&quot;peer&quot;: true,
9034d9040
&lt; 			&quot;peer&quot;: true,

ERROR: npmDepsHash is out of date

The package-lock.json in src is not the same as the in /nix/store/22wg0cdl64nka5d3mrwcpf2iiz72m975-npm-deps.

To fix the issue:
1. Use `lib.fakeHash` as the npmDepsHash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the npmDepsHash field
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vicinae

---

Error logs: `aarch64-linux`

vicinae
<pre>4447d4457
&lt; 			&quot;peer&quot;: true,
7906d7915
&lt; 			&quot;peer&quot;: true,
8332d8340
&lt; 			&quot;peer&quot;: true,
8984d8991
&lt; 			&quot;peer&quot;: true,
9034d9040
&lt; 			&quot;peer&quot;: true,

ERROR: npmDepsHash is out of date

The package-lock.json in src is not the same as the in /nix/store/22wg0cdl64nka5d3mrwcpf2iiz72m975-npm-deps.

To fix the issue:
1. Use `lib.fakeHash` as the npmDepsHash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the npmDepsHash field
</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
