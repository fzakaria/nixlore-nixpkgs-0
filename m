From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 04 Aug 2025 22:27:43 +0000
Message-ID: <428076.c3152614487@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3152614487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > long term the Nix language absolutely needs to evolve
>
> This is frankly unrelated to this discussion since no one has (thus far) been able to establish a consensus on how to evolve the Nix language in the future. Evolution isn't prevented by Nix 2.3 or 2.18 being the min version for Nixpkgs, but a way to do it without waiting until support for Nix versions without support for it can safely be dropped.
>
> The only changes that have been causing breakage has been the introduction of path interpolation which Nix < 2.4 can't parse. This is a new language feature that saves you typing a few characters and isn't even used very often (single digit amount of instances per year I'd guess). There are some new builtins which can be polyfilled except `ceil` and `floor` which aren't really useful in Nixpkgs.

There is also `unsafeDiscardReferences`: https://github.com/NixOS/nixpkgs/pull/425700
