From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Wed, 25 Nov 2026 01:16:11 +0000
Message-ID: <574321.rc4688858760@nixpkgs.nixlore.dev>
In-Reply-To: <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4688858760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -75,9 +80,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    new_version="$(curl -s https://api.github.com/repos/blue-panels/mcommander/releases/latest | pcre2grep -o1 '"tag_name": *"v((([0-9]+)(\.[0-9]+)*))')"
> +    update-source-version mcommander "$new_version"
> +  '';
> +
>    meta = {
>      description = "M-Commander: Midnight Commander fork with panel plugins, mcstruct and an embedded terminal";
>      homepage = "https://github.com/blue-panels/mcommander";
> +    downloadPage = "https://github.com/blue-panels/mcommander/releases";

```suggestion
```
that is only useful if the homepage is not the source code
