From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome: Ordering Cycle
Date: Fri, 07 Nov 2025 09:21:45 +0000
Message-ID: <459304.c3501456298@nixpkgs.nixlore.dev>
In-Reply-To: <459304@nixpkgs.nixlore.dev>
References: <459304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459304#issuecomment-3501456298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It starts for me in a VM so I did not look into it yet. Maybe systemd
breaks the cycle non-deterministically? Will take a look on Saturday.

On Fri, 7 Nov 2025, 00:44 Fabián Heredia Montiel, ***@***.***>
wrote:

> *fabianhjr* left a comment (NixOS/nixpkgs#459304)
> <https://github.com/NixOS/nixpkgs/issues/459304#issuecomment-3499863406>
>
> I suspect the loop might have been introduced here:
> https://github.com/NixOS/nixpkgs/pull/440720/files#diff-83b758b1d8273403f59c2f2a6ae411f7f59f3add324cc88976c0722db587ef48
>
> I don't think I will have time to tinker/check the ordering until sunday
> so if anyone can/wants to work on this I would appreciate it. :3
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/459304#issuecomment-3499863406>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY4A4C4KZMHYRIPOEM333PMNNAVCNFSM6AAAAACLMLPAEGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTIOJZHA3DGNBQGY>
> .
> You are receiving this because you are on a team that was mentioned.Message
> ID: ***@***.***>
>
