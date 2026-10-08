From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Thu, 08 Oct 2026 07:51:48 +0000
Message-ID: <569853.c6055343173@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-6055343173
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on the road, feel free to revert if this is too much rebuilds and we
can reland it!

--

Ryan Lahfa

Le jeu. 8 oct. 2026, 09:49, Maximilian Bosch ***@***.***> a
écrit :

> *Ma27* left a comment (NixOS/nixpkgs#569853)
> <https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-6055302187>
>
> Argh, of course this induces rebuilds to systemd.
> @RaitoBezarius <https://github.com/RaitoBezarius> unless there's any
> objections from you, I'd try to get rid of the rebuild (should be a matter
> of gating the meson flags behind optionals) and reverse this on staging.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/569853?email_source=notifications&email_token=AACMZRFCU7BSYPZEB6FG6SD5S5BKLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMMBVGUZTAMRRHA32M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#issuecomment-6055302187>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRGSTKXQWPUR6OEN3I35S5BKLAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU3DSMBUHA2TCMRWUF3AE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
