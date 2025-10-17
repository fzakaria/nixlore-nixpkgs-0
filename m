From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senpai: install desktop file
Date: Fri, 17 Oct 2025 19:00:19 +0000
Message-ID: <452903.rc2440950545@nixpkgs.nixlore.dev>
In-Reply-To: <452903.rc2440844619@nixpkgs.nixlore.dev>
References: <452903@nixpkgs.nixlore.dev> <452903.rc2440844619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452903#discussion_r2440950545
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
> @@ -33,6 +33,7 @@ buildGoModule rec {
>      scdoc < doc/senpai.1.scd > doc/senpai.1
>      scdoc < doc/senpai.5.scd > doc/senpai.5
>      installManPage doc/senpai.*
> +    install -D -m 444 -t $out/share/applications contrib/senpai.desktop

Thanks!
