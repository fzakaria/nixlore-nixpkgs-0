From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corepack: 0.34.6 -> 0.34.7
Date: Wed, 22 Apr 2026 07:56:51 +0000
Message-ID: <512286.c4294518422@nixpkgs.nixlore.dev>
In-Reply-To: <512286@nixpkgs.nixlore.dev>
References: <512286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512286#issuecomment-4294518422
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512286`
Commit: [`a51139f5d3d977abc81ce12883f94fd8c57d851e`](https://github.com/NixOS/nixpkgs/commit/a51139f5d3d977abc81ce12883f94fd8c57d851e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a51139f5d3d977abc81ce12883f94fd8c57d851e..pull/512286/head))
Merge: [`2be6dd299d74e03a7631960350c6a5c7332d79ef`](https://github.com/NixOS/nixpkgs/commit/2be6dd299d74e03a7631960350c6a5c7332d79ef)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24766762396

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corepack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corepack

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- corepack

---

Error logs: `x86_64-darwin`

corepack
<pre>/nix/store/arp3y3pri4gpwi0sgxdbff69p11ijiin-corepack-0.34.7/dist/yarnpkg.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/zbrcaxm0dcs3jcvjqi66v9c1wr6bikzk-nodejs-slim-24.14.0/bin/node&quot;
making symlink relative: /nix/store/arp3y3pri4gpwi0sgxdbff69p11ijiin-corepack-0.34.7/dist/pnpm.js
making symlink relative: /nix/store/arp3y3pri4gpwi0sgxdbff69p11ijiin-corepack-0.34.7/dist/corepack.js
making symlink relative: /nix/store/arp3y3pri4gpwi0sgxdbff69p11ijiin-corepack-0.34.7/dist/yarn.js
making symlink relative: /nix/store/arp3y3pri4gpwi0sgxdbff69p11ijiin-corepack-0.34.7/dist/pnpx.js
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }

⎯⎯⎯⎯⎯⎯⎯ Startup Error ⎯⎯⎯⎯⎯⎯⎯⎯
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- corepack

---

Error logs: `aarch64-darwin`

corepack
<pre>/nix/store/fklq0zkcd9sa50rb3jdpry3db2bk8xxr-corepack-0.34.7/dist/yarnpkg.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/z05gk72w5i2d4as6kdx338q4c1jy5y1f-nodejs-slim-24.14.0/bin/node&quot;
making symlink relative: /nix/store/fklq0zkcd9sa50rb3jdpry3db2bk8xxr-corepack-0.34.7/dist/pnpm.js
making symlink relative: /nix/store/fklq0zkcd9sa50rb3jdpry3db2bk8xxr-corepack-0.34.7/dist/yarn.js
making symlink relative: /nix/store/fklq0zkcd9sa50rb3jdpry3db2bk8xxr-corepack-0.34.7/dist/corepack.js
making symlink relative: /nix/store/fklq0zkcd9sa50rb3jdpry3db2bk8xxr-corepack-0.34.7/dist/pnpx.js
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }

⎯⎯⎯⎯⎯⎯⎯ Startup Error ⎯⎯⎯⎯⎯⎯⎯⎯
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

</pre>
