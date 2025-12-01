From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: build from source
Date: Mon, 01 Dec 2025 17:58:46 +0000
Message-ID: <465460.c3598066679@nixpkgs.nixlore.dev>
In-Reply-To: <465460@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460#issuecomment-3598066679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/pwr20dhk110j1ypls9vk3g8r0id60lvk-woodpecker-cli-3.12.0.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/5nyndd97zlzchmfjfn6ccm717ywl6zdd-woodpecker-webui-pnpm-deps.drv':
         specified: sha256-34N20FvgBbJAa28u56ZrYrT16J/+8OPuIm1O7EYGVc0=
            got:    sha256-Mx5Q9Zdv4sJGRDs3dYio7IfktFvauLJqZxGBhOOjdo4=
building '/nix/store/vwmgszd00vnkh7c4kvb7zgxsdh4v18f6-woodpecker-agent-3.12.0.drv'...
error: Cannot build '/nix/store/j4z35lcmap8ywcqn8anv6dcmf8yxls10-woodpecker-webui-3.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/maaajlp8h5gy9zyjgfhaipzj07qnnmrl-woodpecker-webui-3.12.0
error: Cannot build '/nix/store/5d1sj67zvji29wdkm6w2zxbfqjrwnz85-woodpecker-server-3.12.0-go-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/91lxrnn9hkddvxgcy5z8f3lq1c05dn49-woodpecker-server-3.12.0-go-modules
error: Cannot build '/nix/store/wac2vx3qv4qmjd03iq8csqx080pirzdb-woodpecker-server-3.12.0.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/jlpxi6257kilc9wdrxn3a7qa11wk3kbg-woodpecker-server-3.12.0
```

Cab you open a follow up PR to fix the hash, please?
