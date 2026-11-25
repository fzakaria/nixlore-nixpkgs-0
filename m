From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 17:31:15 +0000
Message-ID: <593145.c7169620926@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7169620926
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated our deployment to latest and everything looks fine and dandy, so I can't repro and bisect myself.

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/mg2cbakykwxl3hf76ia02zv5xac94kqx-source`
```

Our config is here: https://git.darmstadt.ccc.de/mrmcd/infra/nixos-config/-/blob/main/modules/pretix/default.nix?ref_type=heads
