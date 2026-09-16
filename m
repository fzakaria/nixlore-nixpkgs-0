From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Wed, 16 Sep 2026 21:54:36 +0000
Message-ID: <526315.rc4031141371@nixpkgs.nixlore.dev>
In-Reply-To: <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev> <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#discussion_r4031141371
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
> @@ -64,10 +68,27 @@ let
> [...]
>    # into `~/.local/share/fonts/`, otherwise the default template fonts, and
>    # things like bullet points, will not look as expected.
> +  #
> +  # To make fonts packaged with Nix available to OnlyOffice, add the packages using the `extraFontPackages' attribute:
> +  # (onlyoffice-desktopeditors.override { extraFontPackages = [ pkgs.font-bh-ttf ]; })
>  
>    # TODO: Find out which of these fonts we'd be allowed to distribute along
>    #       with this package, or how to make this easier for users otherwise.

```suggestion
```
