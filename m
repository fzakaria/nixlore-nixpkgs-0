From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed for migrating Grafana secret key
Date: Sun, 08 Mar 2026 19:11:36 +0000
Message-ID: <495278.c4019807606@nixpkgs.nixlore.dev>
In-Reply-To: <495278@nixpkgs.nixlore.dev>
References: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278#issuecomment-4019807606
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe your requests are addressed with this follow-up. Please let me know what you think / if you're missing something.

The new documentation looks good, thank you for following up on this!

> > after setting a new key and doing nothing else
> 
> Are you having any secrets configured in your data-source such as basic-auth credentials? Otherwise this probably didn't affect anything at all on your end.

I'm just using the default Grafana auth, whatever that is. I haven't touched it since I first installed it a couple of years(?) ago. And everything is working after generating a secret key. So you're probably right.
