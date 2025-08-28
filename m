From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Thu, 28 Aug 2025 15:55:29 +0000
Message-ID: <436857.c3234066196@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3234066196
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, turns out there's a systemd option for preserving `RuntimeDirectory` on restart, LOL. So we can leave the defaults exactly as is and touch nothing, only enable this option so that restarts don't screw up other instances.
> > Let me know if it looks good.
> 
> This was suggested here #407068 by @alyssais:
> 
>     * [nixos/anubis: preserve runtime directory #407068 (comment)](https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-2881177224)
> 
>     * [nixos/anubis: preserve runtime directory #407068 (comment)](https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-2881200945)

Whoops, missed it. And it makes the tests fail... Wow, that's a pain.

I think your approach in https://github.com/NixOS/nixpkgs/pull/437667 is best with just few little caveats. I think we can close this PR and https://github.com/NixOS/nixpkgs/pull/407068 in favor of yours.
