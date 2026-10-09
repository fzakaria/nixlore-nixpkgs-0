From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buzz-agent, buzz-dev-mcp, git-credential-nostr, git-sign-nostr, buzz-acp, buzz-backend-kubernetes: init at 0.5.28
Date: Fri, 09 Oct 2026 10:23:01 +0000
Message-ID: <570552.c6079002345@nixpkgs.nixlore.dev>
In-Reply-To: <570552@nixpkgs.nixlore.dev>
References: <570552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570552#issuecomment-6079002345
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570552`
Commit: [`cb44b8d1781b03b7800f2a6504978cab622d86cb`](https://github.com/NixOS/nixpkgs/commit/cb44b8d1781b03b7800f2a6504978cab622d86cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb44b8d1781b03b7800f2a6504978cab622d86cb..pull/570552/head))
Merge: [`3a33a11130f4b7fe7ee4e82e0cfaab0fc7e48e82`](https://github.com/NixOS/nixpkgs/commit/3a33a11130f4b7fe7ee4e82e0cfaab0fc7e48e82)

Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/37906255546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/380isfzh94i6hjza8dvs8dddrh9jkzl1-buzz-cli-0.1.0-unstable-2026-10-06 \
  /nix/store/iwld5kkvjyjsfzzxacxki8d6pry0xrbi-git-sign-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/z8paz98bbvyzjc629s9fh1v5bkfz1w4y-git-credential-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/kq6ahmcssspvfsxw3s8mzfwziyabwa27-buzz-acp-0.1.0-unstable-2026-10-06 \
  /nix/store/4v9h75g13kfsisx05rchqv8n1prnq37k-buzz-agent-0.1.0-unstable-2026-10-06 \
  /nix/store/r4ii355gwk06fpma9s4avw6sn5gfrdvb-buzz-backend-kubernetes-0.1.0-unstable-2026-10-06 \
  /nix/store/0xi8fxqjv19cz01ckm3fv712fj4f14ga-buzz-dev-mcp-0.1.0-unstable-2026-10-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/gch40bpkr7kkd3cvlpr8j9s45vfgyy4i-git-credential-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/ma87c2gd87b09gaj4hij0gf1g8kz4vnw-git-sign-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/crl1j7m5cmpfyas3n37zq9k7k1kcg9mz-buzz-cli-0.1.0-unstable-2026-10-06 \
  /nix/store/6bx45fnwp8shm74s3bc539macr982s5p-buzz-backend-kubernetes-0.1.0-unstable-2026-10-06 \
  /nix/store/zagd8wcccmc7rjbgjhfd76m5mf325fak-buzz-dev-mcp-0.1.0-unstable-2026-10-06 \
  /nix/store/6xp1xkd8sxagxfml6qxb3bvsr3avykh2-buzz-agent-0.1.0-unstable-2026-10-06 \
  /nix/store/gr1b5raskr29mgk7n2yf93rnb55xg5wg-buzz-acp-0.1.0-unstable-2026-10-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/xjhm4sv5ydccq5lzhg49cliqbs9qyxv1-buzz-backend-kubernetes-0.1.0-unstable-2026-10-06 \
  /nix/store/027yf3qq2m2cfnmqh9wgncr562krg1dk-git-credential-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/prqsd594azafv0vjr6aq6nnv48il6qcs-buzz-cli-0.1.0-unstable-2026-10-06 \
  /nix/store/qrmi00mshn4kfmwp4kmfr1vb4y6wy9qs-buzz-acp-0.1.0-unstable-2026-10-06 \
  /nix/store/nw18spd0yk0cvkrb3dr310wiibk7j2qw-buzz-dev-mcp-0.1.0-unstable-2026-10-06 \
  /nix/store/iniprl1lhcibl6fsryv9amplm687mv4r-git-sign-nostr-0.1.0-unstable-2026-10-06 \
  /nix/store/4y9mz7dl6zh6fhmb988b1lgn6pcj2pyy-buzz-agent-0.1.0-unstable-2026-10-06
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- buzz-acp
- buzz-cli
- buzz-backend-kubernetes
- git-credential-nostr
- git-sign-nostr
- buzz-agent
- buzz-dev-mcp

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- buzz-acp
- buzz-cli
- buzz-agent
- git-credential-nostr
- buzz-backend-kubernetes
- git-sign-nostr
- buzz-dev-mcp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- buzz-acp
- buzz-agent
- buzz-backend-kubernetes
- buzz-cli
- buzz-dev-mcp
- git-credential-nostr
- git-sign-nostr
