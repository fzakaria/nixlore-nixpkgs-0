From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx: add versionCheckHook; adopt
Date: Mon, 03 Nov 2025 23:05:53 +0000
Message-ID: <458220.c3482961724@nixpkgs.nixlore.dev>
In-Reply-To: <458220@nixpkgs.nixlore.dev>
References: <458220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458220#issuecomment-3482961724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458220`
Commit: [`ae803875fa0c82970b1c8c54aaecd84f246e1445`](https://github.com/NixOS/nixpkgs/commit/ae803875fa0c82970b1c8c54aaecd84f246e1445) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae803875fa0c82970b1c8c54aaecd84f246e1445..pull/458220/head))
Merge: [`23ad4c9ba34e1ab88956e0015ab841bcfd2e086b`](https://github.com/NixOS/nixpkgs/commit/23ad4c9ba34e1ab88956e0015ab841bcfd2e086b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19050504350

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fx

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fx

---

Error logs: `x86_64-darwin`

fx
<pre>
First run (cache misses):
  Search &#x27;MacBook&#x27;: 76.542µs (4 results)
  Search &#x27;Pro&#x27;: 33.042µs (5 results)
  Search &#x27;\d+&#x27;: 22.5µs (6 results)
  Search &#x27;(?i)alice&#x27;: 17.167µs (1 results)
  Search &#x27;laptops&#x27;: 15.708µs (2 results)

Second run (cache hits):
  Search &#x27;MacBook&#x27;: 13.083µs (4 results) [CACHED]
  Search &#x27;Pro&#x27;: 417ns (5 results) [CACHED]
  Search &#x27;\d+&#x27;: 292ns (6 results) [CACHED]
  Search &#x27;(?i)alice&#x27;: 250ns (1 results) [CACHED]
  Search &#x27;laptops&#x27;: 250ns (2 results) [CACHED]

Cache stats: 5 entries cached
=== Demo Complete ===
FAIL
FAIL	github.com/antonmedv/fx	1.916s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fx

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458220`
Commit: [`ae803875fa0c82970b1c8c54aaecd84f246e1445`](https://github.com/NixOS/nixpkgs/commit/ae803875fa0c82970b1c8c54aaecd84f246e1445) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae803875fa0c82970b1c8c54aaecd84f246e1445..pull/458220/head))
Merge: [`23ad4c9ba34e1ab88956e0015ab841bcfd2e086b`](https://github.com/NixOS/nixpkgs/commit/23ad4c9ba34e1ab88956e0015ab841bcfd2e086b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19050504350

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fx

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fx
