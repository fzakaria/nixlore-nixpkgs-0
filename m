From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 04:28:53 +0000
Message-ID: <497465.c4181818979@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4181818979
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497465`
Commit: [`6227ae18bf073edc4baa44a9c2d6f6d238e6abed`](https://github.com/NixOS/nixpkgs/commit/6227ae18bf073edc4baa44a9c2d6f6d238e6abed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6227ae18bf073edc4baa44a9c2d6f6d238e6abed..pull/497465/head))
Merge: [`ad5cbb6800cacc17afd0558f2f8e6df0592928e9`](https://github.com/NixOS/nixpkgs/commit/ad5cbb6800cacc17afd0558f2f8e6df0592928e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23933648083

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zq4ranpifhvfmnyy5igwd88fz3naw664-t3code-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndv70b6hqjg9hfszxyif2imgp1disf6j-t3code-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code

---

Error logs: `x86_64-darwin`

t3code
<pre>gyp info ok
&gt; Cleaning release folder...
&gt; Moving conpty.dll...
  SKIPPED (not Windows)
/nix/build/nix-38096-2116077082/source
configurePhase completed in 57 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.11/bun-darwin-x64-baseline.zip
$ vite build
error during build:
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}
error: script &quot;build&quot; exited with code 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code

---

Error logs: `aarch64-darwin`

t3code
<pre>  CXX(target) Release/obj.target/spawn-helper/src/unix/spawn-helper.o
  LINK(target) Release/spawn-helper
make: Leaving directory &#x27;/nix/build/nix-5492-808315778/source/node_modules/.bun/node-pty@1.1.0/node_modules/node-pty/build&#x27;
gyp info ok
&gt; Cleaning release folder...
&gt; Moving conpty.dll...
  SKIPPED (not Windows)
/nix/build/nix-5492-808315778/source
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
$ vite build
error during build:
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}
error: script &quot;build&quot; exited with code 1</pre>
