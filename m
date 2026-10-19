From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buzz-desktop: init at 0.5.28
Date: Mon, 19 Oct 2026 22:54:30 +0000
Message-ID: <571723.c6279140265@nixpkgs.nixlore.dev>
In-Reply-To: <571723@nixpkgs.nixlore.dev>
References: <571723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723#issuecomment-6279140265
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571723`
Commit: [`5ba39293fae702d0e97bd6a3ee3236274164df5e`](https://github.com/NixOS/nixpkgs/commit/5ba39293fae702d0e97bd6a3ee3236274164df5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ba39293fae702d0e97bd6a3ee3236274164df5e..pull/571723/head))
Merge: [`e724fde8212f28c7e55d35d987468a80af9e6d45`](https://github.com/NixOS/nixpkgs/commit/e724fde8212f28c7e55d35d987468a80af9e6d45)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/39312562906/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/a35r1hcn9pc8axrass7v68rkf1nvf1rz-buzz-agent-0.1.0-unstable-2026-10-09 \
  /nix/store/6fm582jxc19zxxccb8i94rhaayb9yyg8-git-credential-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/p028wi9s97hcmdq3vx3867m4gqf0izv4-git-sign-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/haa3r3yardgqcarm283hlqx1jzs46jj0-buzz-cli-0.1.0-unstable-2026-10-09 \
  /nix/store/2g0gpf9a39qc05galhifnyma0y3ax7s3-buzz-dev-mcp-0.1.0-unstable-2026-10-09 \
  /nix/store/88l94n0c366zz64389xiirh0wf7jkpnd-buzz-acp-0.1.0-unstable-2026-10-09 \
  /nix/store/c1qh72hy0n4vzngslcjy2zchrrlfxc05-buzz-desktop-0.5.28 \
  /nix/store/sibacpjisivwkkll2y210j60fk5jc0bg-buzz-backend-kubernetes-0.1.0-unstable-2026-10-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/hwhichsp431pggbai5km9s8l0jpfardj-buzz-agent-0.1.0-unstable-2026-10-09 \
  /nix/store/qza0bjjj0vywllvbnxhsc086bx53bi0z-buzz-backend-kubernetes-0.1.0-unstable-2026-10-09 \
  /nix/store/3q5zrp6jwh3iqz0is19fnaxd97x1m9pi-buzz-acp-0.1.0-unstable-2026-10-09 \
  /nix/store/6d2rd7f1p722harqjjr0qaljpa705w6c-buzz-dev-mcp-0.1.0-unstable-2026-10-09 \
  /nix/store/jcmpsq0ija1i7gwd6bkz66yg2nzc28nd-buzz-desktop-0.5.28 \
  /nix/store/cnmqk6xs4dfcn87d9rwxr6hdr2hnrmmz-git-sign-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/8plyyh7g515gvwjqslg9gc96iva45d8l-git-credential-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/dl32n9nmpvwsp8bl65bkxks52rgs147p-buzz-cli-0.1.0-unstable-2026-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/5ax30fl1gd4bsw3ki50piygimb9ibwjy-buzz-backend-kubernetes-0.1.0-unstable-2026-10-09 \
  /nix/store/xpg2aihh7dkcq9mdfmw1dikn2di29d22-git-credential-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/qxh1k87b1b0c6a5da8fi5nh6acapyyq8-buzz-desktop-0.5.28 \
  /nix/store/a1rsnryyfffvpc27v9agqzkcnwwif64q-buzz-cli-0.1.0-unstable-2026-10-09 \
  /nix/store/1qlpv1c1ivi97cg04ip22vgvxwjhqxhl-buzz-acp-0.1.0-unstable-2026-10-09 \
  /nix/store/hibvhk9arv89fyncv3n1fcclamzfngkf-buzz-dev-mcp-0.1.0-unstable-2026-10-09 \
  /nix/store/8lg2fafjhgsv4p7dynn9dsb5f5879f5v-git-sign-nostr-0.1.0-unstable-2026-10-09 \
  /nix/store/rxk382nrq6rg4fzfhswpwrxv3qrq49c9-buzz-agent-0.1.0-unstable-2026-10-09
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- buzz-backend-kubernetes
- buzz-cli
- buzz-agent
- buzz-acp
- git-credential-nostr
- git-sign-nostr
- buzz-dev-mcp
- buzz-desktop

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- buzz-backend-kubernetes
- buzz-cli
- buzz-agent
- buzz-acp
- git-credential-nostr
- git-sign-nostr
- buzz-dev-mcp
- buzz-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- buzz-acp
- buzz-agent
- buzz-backend-kubernetes
- buzz-cli
- buzz-desktop
- buzz-dev-mcp
- git-credential-nostr
- git-sign-nostr
