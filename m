From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniroute: 3.8.53 -> 3.8.54
Date: Sat, 21 Nov 2026 19:53:31 +0000
Message-ID: <590496.c7068353047@nixpkgs.nixlore.dev>
In-Reply-To: <590496@nixpkgs.nixlore.dev>
References: <590496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590496#issuecomment-7068353047
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590496`
Commit: `dc5367ff47b4230a16d1ac45c04532ca2cda9daa`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- omniroute

---

Error logs: `x86_64-linux`

omniroute
<pre>    at async node:internal/modules/esm/loader:647:26
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
  status: 1,
  signal: null,
  output: [ null, null, null ],
  pid: 2461,
  stdout: null,
  stderr: null
}

Node.js v24.22.2

ERROR: `npm run build:cli [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:cli) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
