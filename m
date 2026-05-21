From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 21 May 2026 18:07:01 +0000
Message-ID: <521962.rc3283355608@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3282621467@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3282621467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3283355608
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -118,8 +144,9 @@ buildDotnetModule rec {
>        gepbird
>        thiagokokada
>        Guanran928
> +      philocalyst
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = lib.platforms.all;

Sure! I try to go with innocent-until-proven-guilty, but idm either way
