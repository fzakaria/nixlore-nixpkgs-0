From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 08:03:24 +0000
Message-ID: <498320.c4029437954@nixpkgs.nixlore.dev>
In-Reply-To: <498320@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#issuecomment-4029437954
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[My hydra is currently building](https://hydra.cloud.bsocat.net/eval/855753) all of my infra machines [using this PR](https://git.shell.bsocat.net/infra/commit/?h=e3fe98bf9d99ed336d425fef213bf380bb6d1d6b). An [older eval](https://hydra.cloud.bsocat.net/eval/846486) with [failures due to the `systemd-analyze` errors](https://hydra.cloud.bsocat.net/build/951416/nixlog/20) can be [used for comparison](https://hydra.cloud.bsocat.net/eval/855753?compare=846486).

So far things are looking rather good.
