From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 18:51:29 +0000
Message-ID: <489208.c3886287111@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#issuecomment-3886287111
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed that `nix store diff-closures` outputs everything into `stdout`. That causes problems much like #489216. What is the best way to redirect it to `stderr` here?
> 
> This is not an error so it should go to `stdout` IMO.
> 
> Edit: oh wait, does the normal logging from `nix` goes to stderr? I don't remember to be honest.

I believe output that isn't machine readable always should go into stderr. That makes capturing useful output in scripts easier.
