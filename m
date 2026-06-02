From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Tue, 02 Jun 2026 18:35:50 +0000
Message-ID: <521962.rc3343569864@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3299731280@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3299731280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3343569864
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -118,8 +150,9 @@ buildDotnetModule rec {
>        gepbird
>        thiagokokada
>        Guanran928
> +      philocalyst
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

Fair,.
