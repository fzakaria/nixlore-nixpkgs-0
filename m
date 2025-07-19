From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: 4.9.3 -> 4.9.5
Date: Sat, 19 Jul 2025 10:28:10 +0000
Message-ID: <426604.c3092243946@nixpkgs.nixlore.dev>
In-Reply-To: <426604@nixpkgs.nixlore.dev>
References: <426604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426604#issuecomment-3092243946
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426604`
Commit: `63e999bff1f1b61e29b78a4bf2fd742a9a9d70f5`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- flood

---

Error logs: `aarch64-darwin`

flood
<pre>|npm warn While resolving: ajv-keywords@3.5.2
npm warn Found: ajv@6.12.6
npm warn node_modules/ajv-keywords/node_modules/ajv
npm warn
npm warn Could not resolve dependency:
npm warn peer ajv@&quot;^6.9.1&quot; from ajv-keywords@3.5.2
npm warn node_modules/ajv-keywords
npm warn   ajv-keywords@&quot;^3.5.2&quot; from schema-utils@2.7.1
npm warn   node_modules/babel-loader/node_modules/schema-utils
npm warn   4 more (schema-utils, schema-utils, schema-utils, schema-utils)
|npm error code UNABLE_TO_GET_ISSUER_CERT_LOCALLY
|npm error errno UNABLE_TO_GET_ISSUER_CERT_LOCALLY
|npm error request to https://registry.npmjs.org/ajv failed, reason: unable to get local issuer certificate
|npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-build-flood-4.9.5.drv-0/tmp.aIiDjSMZD6/.npm/_logs/2025-07-19T08_33_06_038Z-debug-0.log
|

ERROR: npm prune step failed

If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`.
</pre>
