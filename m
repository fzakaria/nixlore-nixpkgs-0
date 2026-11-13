From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pelican-panel: add postgresql support
Date: Fri, 13 Nov 2026 14:44:10 +0000
Message-ID: <587585.rc4564671541@nixpkgs.nixlore.dev>
In-Reply-To: <587585.rc4564548498@nixpkgs.nixlore.dev>
References: <587585@nixpkgs.nixlore.dev> <587585.rc4564548498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587585#discussion_r4564671541
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -253,80 +283,84 @@ in
> [...]
> -        wantedBy = [ "timers.target" ];
> -        timerConfig = {
> -          OnCalendar = "*-*-* *:*:12";
> -          Persistent = true;
> +        timers.pelican-scheduler = {
> +          wantedBy = [ "timers.target" ];
> +          timerConfig = {
> +            OnCalendar = "*-*-* *:*:12";

I did not change that. I don't understand why it is marked as change....
So I think this should be done by another PR.
