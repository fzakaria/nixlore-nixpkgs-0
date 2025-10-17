From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] immich: 2.0.1 -> 2.1.0
Date: Fri, 17 Oct 2025 15:59:20 +0000
Message-ID: <452385.c3416154930@nixpkgs.nixlore.dev>
In-Reply-To: <452385@nixpkgs.nixlore.dev>
References: <452385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452385#issuecomment-3416154930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452385 --additional-package immich.passthru.tests`
Commit: `872c31c7c5300752df22472eff07af86bcc20002`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- immich
- immich.passthru.tests.immich
- immich.passthru.tests.immich-vectorchord-migration

  :white_check_mark: 5 packages built:

- immich-cli
- immich-machine-learning
- immich-machine-learning.dist
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv

---

Error logs: `x86_64-linux`

immich
<pre>│
│
│
│
│
│
│
│
│
│
│
│
│
│
└─ Failed in 4s at /nix/store/48sdj7riy201vg0m9rk0dm4kpq8r52fl-immich-2.1.0/lib/node_modules/immich/node_modules/.pnpm/sharp@0.34.4/node_modules/sharp
 WARN  Deployment with a shared lockfile has failed. If this is a bug, please report it at &lt;https://github.com/pnpm/pnpm/issues&gt;.
As a workaround, add the following to pnpm-workspace.yaml:

  forceLegacyDeploy: true
 ELIFECYCLE  Command failed with exit code 1.</pre>
