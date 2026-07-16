From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 18:36:29 +0000
Message-ID: <542642.c4995359623@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642#issuecomment-4995359623
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes for `dbeaver-bin` which I maintain look good. I wanted to suggest dropping x86_64-darwin from the update script and sources, but it was already done in #541166 and #541145 (I just wasn't pinged because it was a treewide).
> 
> For other packages (e.g. `brave`) I'm not sure if it's good to default to x86_64-linux if the system is unsupported, why is it a problem if they fail to eval on a system they are not supported on?

Hi,

Have remove `x86_64-darwin`.
Actually, this makes it much easier to bring up a new architecture such as riscv64 or loongarch64, and it's also an opportunity to clean things up and be explicit where we can be.
Plus we get a clear message at eval time, which helps a lot.

Best Regards
