From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 16:49:09 +0000
Message-ID: <483352.c3795061790@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3795061790
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483352`
Commit: [`484c3fb4478717c0ccb052ff435fcad64513044f`](https://github.com/NixOS/nixpkgs/commit/484c3fb4478717c0ccb052ff435fcad64513044f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/484c3fb4478717c0ccb052ff435fcad64513044f..pull/483352/head))
Merge: [`dd99ad80dd711d5bc1f457edb632e5d1625add4c`](https://github.com/NixOS/nixpkgs/commit/dd99ad80dd711d5bc1f457edb632e5d1625add4c)

Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/21318167788

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pawn-appetit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pawn-appetit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pawn-appetit

---

Error logs: `x86_64-darwin`

pawn-appetit
<pre>
&gt; pawn-appetit@0.11.0 build-vite /nix/build/nix-4741-693715926/source
&gt; tsc --noEmit &amp;&amp; vite build

vite v7.3.1 building client environment for production...
node:internal/dns/promises:88
    this.reject(new DNSException(err, &#x27;getaddrinfo&#x27;, this.hostname));
                ^

Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

Node.js v24.13.0
 ELIFECYCLE  Command failed with exit code 1.
       Error beforeBuildCommand `pnpm build-vite` failed with exit code 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pawn-appetit

---

Error logs: `aarch64-darwin`

pawn-appetit
<pre>
&gt; pawn-appetit@0.11.0 build-vite /nix/build/nix-3109-3144055705/source
&gt; tsc --noEmit &amp;&amp; vite build

vite v7.3.1 building client environment for production...
node:internal/dns/promises:88
    this.reject(new DNSException(err, &#x27;getaddrinfo&#x27;, this.hostname));
                ^

Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

Node.js v24.13.0
 ELIFECYCLE  Command failed with exit code 1.
       Error beforeBuildCommand `pnpm build-vite` failed with exit code 1</pre>
