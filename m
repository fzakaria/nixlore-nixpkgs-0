From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools: set licenses
Date: Tue, 11 Aug 2026 20:59:02 +0000
Message-ID: <550609.rc3761670400@nixpkgs.nixlore.dev>
In-Reply-To: <550609.rc3761222168@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev> <550609.rc3761222168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609#discussion_r3761670400
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
> @@ -95,7 +95,7 @@ mkAppleDerivation {
>  
>    meta = {
>      description = "Advanced commands package for Darwin";
> -    license = [
> +    license = lib.licenses.AND [
>        lib.licenses.apsl10
>        lib.licenses.apsl20
>      ];

> gencat uses something resembling the ISC license, but with a weird copyright clause ([source](https://github.com/apple-oss-distributions/adv_cmds/blob/6bed8737a34dbb54782a18f47dccf933a9967a12/gencat/gencat.c#L2-L20))

Looks closer to `SMLNJ` than `ISC`
