From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.16.11 -> 6.17.4
Date: Mon, 20 Oct 2025 14:20:31 +0000
Message-ID: <453709.c3422295300@nixpkgs.nixlore.dev>
In-Reply-To: <453709@nixpkgs.nixlore.dev>
References: <453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453709#issuecomment-3422295300
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if the `10.rebuild-nixos-tests` label is not added, it doesn't matter if the PR is for a kernel as long as it's made by the bot.

No, I don't think that conclusion is correct in all cases. What matters is whether *all nixos tests are rebuilt or not*. For <500 rebuilds, the label is added if that's the case. For >=500 rebuilds, these normally go to staging anyway - by the bot as well. For those there is no label added.
