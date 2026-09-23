From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 21:20:59 +0000
Message-ID: <564869.rc4087426101@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4087426101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -89,6 +91,16 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-5YfXmk4GE1BNdWLFbAvBo1s6SlD3Mo38Oa6zgehTJTs=";
>    };
>  
> +  # The bundled provider credentials (Spotify client id, Qobuz keys, ...) are not part of
> +  # the source repository: upstream provisions them from the private music-assistant/appvars
> +  # repository during its release CI (see music_assistant/helpers/app_vars.py). They are
> +  # shipped inside the official release wheel, so fetch that and extract the app_secrets.json
> +  # to keep providers working out of the box.

```suggestion
  # repository during its release CI (see music_assistant/helpers/app_vars.py).
```
