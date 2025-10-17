From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senpai: install desktop file
Date: Fri, 17 Oct 2025 19:23:11 +0000
Message-ID: <452903.rc2441012360@nixpkgs.nixlore.dev>
In-Reply-To: <452903.patch.03082c7e38f1@nixpkgs.nixlore.dev>
References: <452903@nixpkgs.nixlore.dev> <452903.patch.03082c7e38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452903#discussion_r2441012360
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
> @@ -33,6 +33,10 @@ buildGoModule rec {
>      scdoc < doc/senpai.1.scd > doc/senpai.1
>      scdoc < doc/senpai.5.scd > doc/senpai.5
>      installManPage doc/senpai.*
> +    install -D -m 444 -t $out/share/applications contrib/senpai.desktop
> +    install -D -m 444 res/icon.48.png $out/share/icons/hicolor/48x48/senpai.png
> +    install -D -m 444 res/icon.128.png $out/share/icons/hicolor/128x128/senpai.png
> +    install -D -m 444 res/icon.svg $out/share/icons/hicolor/scalable/senpai.svg

```suggestion
    install -D -m 444 res/icon.48.png $out/share/icons/hicolor/48x48/apps/senpai.png
    install -D -m 444 res/icon.128.png $out/share/icons/hicolor/128x128/apps/senpai.png
    install -D -m 444 res/icon.svg $out/share/icons/hicolor/scalable/apps/senpai.svg
```
