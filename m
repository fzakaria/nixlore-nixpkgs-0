From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: ensure that the power management scripts are never empty
Date: Wed, 11 Mar 2026 05:44:19 +0000
Message-ID: <498592.r3927096667@nixpkgs.nixlore.dev>
In-Reply-To: <498592@nixpkgs.nixlore.dev>
References: <498592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498592#pullrequestreview-3927096667
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets a general LGTM from me, however take that with some salt given that I only had a superficial glance at the diff.

However in terms of testing [my hydra has built](https://hydra.cloud.bsocat.net/eval/855771) my infra [using this PR](https://git.shell.bsocat.net/infra/commit/?h=57511570aefe3f4f32191771262012569ff9fb40). An [older eval](https://hydra.cloud.bsocat.net/eval/846486) with [failures due to the `systemd-analyze` errors](https://hydra.cloud.bsocat.net/build/951416/nixlog/20) can be [used for comparison](https://hydra.cloud.bsocat.net/eval/855771?compare=846486).
