From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 21:55:14 +0000
Message-ID: <552103.c7115092681@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7115092681
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethanolmethanol:

> Man am I lucky with these migrations.
> 
> Stalwart docs for 0.16 to 1.0 say:
> 
> > Before the migration starts, the deployment must meet these conditions:
> > 
> > * The source runs Stalwart 0.16.27. Earlier 0.16 releases **are upgraded to 0.16.27 first**.
> 
> Bumped my flake input, got a weird error because of the `services.stalwart.provision.url{,s}` rename, took a while to troubleshoot.
> 
> Finally, I can bump from `0.16.26` to `0.16.27`!!!
> 
> You fool. You absolute buffoon. You think you can bump your flake input? You think you can update your stalwart instance? You dare come into my terminal and type `nix flake update` and `nixos-rebuild build` my config?
> 
> `error: Cannot build '/nix/store/nzxjy09nry0r6a39nn590hpcrjvh3qr1-stalwart-0.16.27.drv'.`
> 
> Compilation error trace if that helps
> 😞

this is fixed in https://github.com/NixOS/nixpkgs/pull/587371, merged last week I believe. It should be in unstable now.
