From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Sat, 03 Jan 2026 18:44:07 +0000
Message-ID: <476669.c3707270443@nixpkgs.nixlore.dev>
In-Reply-To: <476669@nixpkgs.nixlore.dev>
References: <476669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476669#issuecomment-3707270443
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This was fixed in [#476347](https://github.com/NixOS/nixpkgs/pull/476347)
> 
> hmm, sorry im new to nix, how can i get this change? my flake is up to date on unstable, do I just need to wait for it to be pushed into unstable?

I think you can change your nixpkgs input to:

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/pull/476347/head";
}
```

To get access to it right now
