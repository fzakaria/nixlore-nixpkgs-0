From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: add missing dependency libxcrypt, set strictDeps to true, fix broken test
Date: Wed, 18 Feb 2026 23:02:08 +0000
Message-ID: <491890.c3923654064@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-3923654064
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> ---
> ### `x86_64-darwin` (sandbox = relaxed)
>
>   :x: 3 packages failed to build:
>
>
- dovecot
>
- dovecot-fts-flatcurve
>
- dovecot_pigeonhole
>
>
>
> ---
> ### `aarch64-darwin` (sandbox = relaxed)
>
>   :x: 3 packages failed to build:
>
>
- dovecot
>
- dovecot-fts-flatcurve
>
- dovecot_pigeonhole
>
>

`Dovecot` is already broken on `darwin` with the same error as shown in the `nixpkgs-review-gha` output above.

See [aarch64-darwin](https://hydra.nixos.org/build/319897950) and [x86_64-darwin](https://hydra.nixos.org/build/319897913) on Hydra.
