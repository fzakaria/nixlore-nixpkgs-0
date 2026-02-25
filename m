From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Wed, 25 Feb 2026 11:36:35 +0000
Message-ID: <493689.c3958658663@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3958658663
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see the expression at pkgs/by-name/be/beets/package.nix - you need to use a `python` derivation with a `packageOverrides` argument.

On 25 February 2026 12:09:48 GMT+02:00, Steve Purcell ***@***.***> wrote:
>purcell left a comment (NixOS/nixpkgs#493689)
>
>I suspect this will be fixed by @doronbehar's draft PR https://github.com/NixOS/nixpkgs/pull/488256
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3958172413
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
