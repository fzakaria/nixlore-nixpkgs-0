From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 20:52:31 +0000
Message-ID: <596128.c7445180823@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7445180823
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What i'm currently unsure about is the `age-plugin-tpm` package. I would prefer not to break it like on master. The "best" i could currently come up with (and i hate it) is [release-26.11...herbetom:nixpkgs:release-26.11_age-plugin-tpm_age_1_3](https://github.com/NixOS/nixpkgs/compare/release-26.11...herbetom:nixpkgs:release-26.11_age-plugin-tpm_age_1_3)
> 
> So rename it, add a throw for the old name and have users deal with it. That way at least only users of that package are inconvenienced ...

We could also just mark the package as (temporarily) broken, and if someone really needs the age-1.3-based package, they can just pin an old nixpkgs rev. But perhaps there are still more reasons to keep an `age_1_3` package around for now? This is the only package I am aware of that breaks because of age 1.4.
