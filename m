From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Fri, 05 Dec 2025 14:17:32 +0000
Message-ID: <460344.c3617106922@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3617106922
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This other recent PR can at least be used if you manage your btop configuration within your config: [aristocratos/btop#1357](https://github.com/aristocratos/btop/pull/1357)
> 
> But then you would have to patch btop to not overwrite the config, right? (Easy patch to remove the `Config::set` line, but still.)

I've had btop managed through home manager for ages, never had it mess with my config file.
