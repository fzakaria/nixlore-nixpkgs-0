From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx: fix eval on unsupported systems
Date: Fri, 21 Aug 2026 00:13:17 +0000
Message-ID: <554866.c5363601738@nixpkgs.nixlore.dev>
In-Reply-To: <554866@nixpkgs.nixlore.dev>
References: <554866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554866#issuecomment-5363601738
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM (and it even builds on loongarch64-linux). What's the cause of the build failure on riscv64-linux?

Hi,

I think they no have issue to build only to eval.
That why have set "fix eval" because is pure c app.

Best Regards
