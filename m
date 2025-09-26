From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moonlight-qt: does not launch
Date: Fri, 26 Sep 2025 08:17:52 +0000
Message-ID: <432224.c3337311536@nixpkgs.nixlore.dev>
In-Reply-To: <432224@nixpkgs.nixlore.dev>
References: <432224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432224#issuecomment-3337311536
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran in nix shell and it opened so I’m guessing it was on the macOS side if nothing’s changed. Thanks.

> On Sep 26, 2025, at 12:56 AM, Zhong Jianxin ***@***.***> wrote:
>
>
> azuwis
>  left a comment
> (NixOS/nixpkgs#432224)
>  <https://github.com/NixOS/nixpkgs/issues/432224#issuecomment-3337226177>
> Can not reproduce the problem on latest nixpkgs(3bcb750 <https://github.com/NixOS/nixpkgs/commit/3bcb750c0ff84e838c5821bc7d76e00506adef3d>), macOS 15.6.
>
> Can you try opening moonlight on the terminal, like:
>
> $ moonlight
> $ /nix/store/2fz6ini7vwz9x72cb8ai0xw13sf9s10j-moonlight-qt-6.1.0/bin/moonlight
> $ open '/Applications/Nix Apps/Moonlight.app'
> $ open /nix/store/2fz6ini7vwz9x72cb8ai0xw13sf9s10j-moonlight-qt-6.1.0/Applications/Moonlight.app
> The above 4 commands all succeeded here.
>
> Note: Not a home-manager user, /Applications/Nix Apps/Moonlight.app are generate by nix-darwin environment.systemPackages = [ pkgs.moonlight-qt ];
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/432224#issuecomment-3337226177>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AABARPETY7QVCH5QY24NLJ33UTWSTAVCNFSM6AAAAACDPW4AQGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTGMZXGIZDMMJXG4>.
> You are receiving this because you authored the thread.
>
