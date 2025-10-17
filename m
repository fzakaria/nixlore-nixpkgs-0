From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senpai: install desktop file
Date: Fri, 17 Oct 2025 18:28:05 +0000
Message-ID: <452903.rc2440844619@nixpkgs.nixlore.dev>
In-Reply-To: <452903.patch.03082c7e38f1@nixpkgs.nixlore.dev>
References: <452903@nixpkgs.nixlore.dev> <452903.patch.03082c7e38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452903#discussion_r2440844619
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
> @@ -33,6 +33,7 @@ buildGoModule rec {
>      scdoc < doc/senpai.1.scd > doc/senpai.1
>      scdoc < doc/senpai.5.scd > doc/senpai.5
>      installManPage doc/senpai.*
> +    install -D -m 444 -t $out/share/applications contrib/senpai.desktop

This desktop item will likely be missing its icons, unless you also install them from `res`
