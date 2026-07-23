From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libghostty-vt: 0.1.0-unstable-2026-05-03 -> 0.1.0-unstable-2026-07-20
Date: Thu, 23 Jul 2026 17:03:41 +0000
Message-ID: <544438.c5061179617@nixpkgs.nixlore.dev>
In-Reply-To: <544438@nixpkgs.nixlore.dev>
References: <544438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544438#issuecomment-5061179617
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it wants to use /bin/cp when the sandbox is turned on.
> 
> ```
>   libghostty-vt> _: /bin/cp: Operation not permitted
>   libghostty-vt> error: stderr:
>   libghostty-vt> _: /bin/cp: Operation not permitted
> ```

That was the case before if I undestand correctly, sadly I can't fix it because I don't have access to sandboxed macOS atm.
