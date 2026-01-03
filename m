From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sat, 03 Jan 2026 21:23:32 +0000
Message-ID: <476644.c3707366728@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3707366728
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ambroisie Could you please take a look at [#476644 (comment)](https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3707234139)
> 
> I assume it caused by this
> 
> https://github.com/NixOS/nixpkgs/blob/48f2514de8ef3ef59648056d91abff128d7d626a/pkgs/development/python-modules/fava-portfolio-returns/default.nix#L82
> but not sure what is the best way to address it.

I don't think it is caused by the `pytestFlag` array itself, as it should merely be directing `pytest` to collect tests in the (installed) module.

Unfortunately I do not own a Darwin machine to look at this.
