From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: add magic-wormhole to runtimeExecDeps (p2p pairing)
Date: Wed, 07 Oct 2026 18:38:46 +0000
Message-ID: <571270.c6044411320@nixpkgs.nixlore.dev>
In-Reply-To: <571270@nixpkgs.nixlore.dev>
References: <571270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571270#issuecomment-6044411320
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git-annex.branchable.com/git-annex-p2p/

>  This uses [Magic Wormhole](https://github.com/warner/magic-wormhole)
>  to verify the code phrases and securely communicate the P2P addresses of
>  the repositories, so you will need it installed on both computers that are
>  being paired.

I also tested this of course. It didn't work and having magic wormhole in its path made it work.
