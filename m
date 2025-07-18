From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 15:17:46 +0000
Message-ID: <425977.c3089825941@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089825941
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If linebreak can break something,
> 
> The three versions have three different meanings:
> 
>     * no linebreak — set process environment for one command
> 
>     * export — set process environment for all future commands (but there is only one, so the difference is theoretical)
> 
>     * linebreak without export — set local variable that does not affect the environment of external-to-Bash commands
> 
> 
> Every time I have used Tor, I used whatever the Nixpkgs package brought by default, so I am not fluent in configuration. In your torrc I notice that all IPv4 bridges are commented out and only IPv6 bridges remain, this might work for most users but not all of them…

We even use a custom webtunnel proto fix for Russian users! Weaponized and ready!

As we now with Sweetdogs understand the issue is that webtunnel-client which is runned but exec command in my torrc.txt is failing, the tor itself don't crash, but being stuck at 0%. Ideally we need to apply the same dependencies on webtunnel-client some way and then it will work fully universally as I intended.
