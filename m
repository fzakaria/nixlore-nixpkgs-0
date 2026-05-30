From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 21:36:12 +0000
Message-ID: <525702.c4584921999@nixpkgs.nixlore.dev>
In-Reply-To: <525702@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#issuecomment-4584921999
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know how. I've only been using nix build and the nixpkgs-vet.
> 
> Basically what nixpkgs-review does is
> 
>     * run some trivial checks
> 
>     * builds the package
> 
>     * In case other package depends on it, build them.
> 
> 
> You can use [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) locally (from a nixpkgs cloned repo) and it will build and check on your system or you can use [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) which uses Github actions and allows you to build on all architectures.
> 
> If you are curious on how it looks, here is the run for this PR https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26695377464

nix build use case is more when you are actively making the derivation and trying things out. nixpkgs-review is more the final PR and if it passes maintainers will more easly approve it
