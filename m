From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 08 Aug 2026 20:09:09 +0000
Message-ID: <548099.c5227906484@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5227906484
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 548099`
Commit: [`a83d4d731622f47e08389962b9db6e1811e6efee`](https://github.com/NixOS/nixpkgs/commit/a83d4d731622f47e08389962b9db6e1811e6efee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a83d4d731622f47e08389962b9db6e1811e6efee..pull/548099/head))
Merge: [`cd4df9042294e5782adef4bc36a46241de30604b`](https://github.com/NixOS/nixpkgs/commit/cd4df9042294e5782adef4bc36a46241de30604b)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/31275092389

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sable-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sable-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sable-desktop

---

Error logs: `aarch64-darwin`

sable-desktop
<pre>
&gt; sable@1.20.0 build /nix/build/nix-16213-2467447689/source
&gt; vite build

vite v7.3.5 building client environment for production...
node:internal/dns/promises:89
    this.reject(new DNSException(err, &#x27;getaddrinfo&#x27;, this.hostname));
                ^

Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:89:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

Node.js v24.18.1
 ELIFECYCLE  Command failed with exit code 1.
       Error beforeBuildCommand `pnpm build` failed with exit code 1</pre>
