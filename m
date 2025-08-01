From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: check config before starting service
Date: Fri, 01 Aug 2025 00:43:58 +0000
Message-ID: <429985.c3141759505@nixpkgs.nixlore.dev>
In-Reply-To: <429985@nixpkgs.nixlore.dev>
References: <429985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429985#issuecomment-3141759505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wrote something wrong in services.frigate.settings = ... and the frigate service started failing at runtime.
> 
> As in, it failed and systemd started it again, and it looped like this indefinitely(?). So my alerting for "service in failed state" didn't kick in.

What is the remedy here? StartLimitBurst?
