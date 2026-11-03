From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-cli: 3000.11.92 -> 3000.11.234
Date: Tue, 03 Nov 2026 07:47:44 +0000
Message-ID: <581878.c6598233584@nixpkgs.nixlore.dev>
In-Reply-To: <581878@nixpkgs.nixlore.dev>
References: <581878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581878#issuecomment-6598233584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581878`
Commit: [`7ff9c97b13bce760eeae37fb70f56ab255c542db`](https://github.com/NixOS/nixpkgs/commit/7ff9c97b13bce760eeae37fb70f56ab255c542db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ff9c97b13bce760eeae37fb70f56ab255c542db..pull/581878/head))
Merge: [`4fc0ad1b5ec604da77b4d867ad68088d2e833183`](https://github.com/NixOS/nixpkgs/commit/4fc0ad1b5ec604da77b4d867ad68088d2e833183)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41596792153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8z123k61db2rfxzjwdmjsm6kz6gy1dp5-devin-cli-3000.11.234-man \
  /nix/store/crf4wgy15ls4jv8wjpli51szq7cas467-devin-cli-3000.11.234-doc \
  /nix/store/cdh7f8rlakk52z6l24drmi16f2k8h0wp-devin-cli-3000.11.234
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8f7m7m6wmlmzbj147rqlhyy13hy77m8-devin-cli-3000.11.234-man \
  /nix/store/37k9014blssx5y4qxjicckkj9wngmnl2-devin-cli-3000.11.234 \
  /nix/store/dr4c99dx16c1glyvl944d5v0p9nk4bir-devin-cli-3000.11.234-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7m43j60flbf8wsaj54zpzb994gzkxnnz-devin-cli-3000.11.234-man \
  /nix/store/cqsayc9rw99y1vcqylgzki9cyq0xxg7j-devin-cli-3000.11.234 \
  /nix/store/jqjk78hgmdrykg3bznydph0qpi68kva9-devin-cli-3000.11.234-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- devin-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- devin-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- devin-cli
