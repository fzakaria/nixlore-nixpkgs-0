From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 02:14:06 +0000
Message-ID: <510650.c4321061573@nixpkgs.nixlore.dev>
In-Reply-To: <510650@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#issuecomment-4321061573
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with modules so can't say anything about that code. Package looks good.
> 
> It looks like the [original](https://github.com/pigmonkey/nmtrust) nmtrust has been untouched for a few years, do you plan maintain the [repo](https://github.com/brett/nmtrust-nix) you're referencing from the package? Even if you do, it might be too young for nixpkgs (see [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md))

The upstream package is mature and in stable use -- unless NetworkManager drastically changes, it is essentially complete.  I do intend to maintain the nixos port as it is also now in daily, stable use.

> Also, please note that while there is not an official policy regarding LLM generated/assisted packages, there is _also_ not a go ahead. and these packages require extra consideration. I say this since you have `CLAUDE.md` in your `.gitignore` upstream, though of course this doesn't tell me the extend to which you used LLMs.

Noted.  As I'm new to maintaining nixpkgs (although not a new maintainer...), I did use Claude to validate my submission so-as to minimize the chances for rejection.
