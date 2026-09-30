From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 30 Sep 2026 11:32:15 +0000
Message-ID: <564869.rc4144084412@nixpkgs.nixlore.dev>
In-Reply-To: <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev> <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4144084412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -6,6 +6,12 @@
> [...]
>  }:
>  
> +# Some providers (spotify, qobuz, ...) require shared provider credentials that are not
> +# part of the upstream source repository. The package includes them from the official
> +# release wheel by default (see pkgs/by-name/mu/music-assistant/package.nix). Users can
> +# disable this or override them with MASS_APP_VAR_* environment variables, documented on
> +# the providers option.
> +

```suggestion
```
duplication of below, I hope
