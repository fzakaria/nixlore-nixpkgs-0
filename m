From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Thu, 26 Feb 2026 17:09:47 +0000
Message-ID: <493689.c3967973668@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3967973668
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see the expression at pkgs/by-name/be/beets/package.nix - you need to use a `python` derivation with a `packageOverrides` argument.
> […](#)

i tried using the method from @purcell's post above but it still fails trying to install `python3.13-requests-ratelimiter-0.8.0`. is there something else i need to update to test this properly?
