From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-cli: 6.14.2 -> 6.15.0
Date: Tue, 20 Oct 2026 06:20:49 +0000
Message-ID: <574506.c6284772627@nixpkgs.nixlore.dev>
In-Reply-To: <574506@nixpkgs.nixlore.dev>
References: <574506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574506#issuecomment-6284772627
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574506`
Commit: [`0afda2c89c43a3e698bf9e149b799a7bcd6d39ed`](https://github.com/NixOS/nixpkgs/commit/0afda2c89c43a3e698bf9e149b799a7bcd6d39ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0afda2c89c43a3e698bf9e149b799a7bcd6d39ed..pull/574506/head))
Merge: [`13f179662dde0f3e93775d0d653a5e95845b446b`](https://github.com/NixOS/nixpkgs/commit/13f179662dde0f3e93775d0d653a5e95845b446b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39378720488/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c8gwiinwj64izmyawifjb5mhdbxm1a7-sensu-go-cli-6.15.0 \
  /nix/store/l4pcr95hcs9zs846b8k8yybvx3lmri17-sensu-go-agent-6.15.0 \
  /nix/store/2p5jv9jdfagb2w8pd46qc3y9rpn3zg5y-sensu-go-backend-6.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rsxxcvafszb4wmrwk65xkk45xvgv5pnm-sensu-go-agent-6.15.0 \
  /nix/store/fvlsa76j3wq5lh956zzxmgfzhak4gdpq-sensu-go-cli-6.15.0 \
  /nix/store/y4zr0s85hyjd9hss3r41g554k4l9wvx7-sensu-go-backend-6.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndcfsj6rfhzybkfkmy7wr6gvvnpsvvif-sensu-go-cli-6.15.0 \
  /nix/store/93a19146dvn4ava7f4598nw8fs1c78cf-sensu-go-agent-6.15.0 \
  /nix/store/72pya19012gsjx85gz32526fyqajfjrb-sensu-go-backend-6.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- sensu-go-cli
- sensu-go-backend
- sensu-go-agent

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli
