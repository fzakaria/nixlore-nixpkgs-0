From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Wed, 08 Apr 2026 11:47:23 +0000
Message-ID: <503933.rc3051098032@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3034100851@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3034100851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3051098032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -14,20 +14,12 @@ let
> [...]
> -        };
> +      music-assistant-models = super.music-assistant-models.overridePythonAttrs (oldAttrs: {
> +        version = "1.1.108";
>  
> -        postPatch = ''
> -          substituteInPlace pyproject.toml \
> -            --replace-fail "0.0.0" "${version}"
> -        '';

This is now done in pkgs/development/python-modules/music-assistant-models/default.nix via finalAttrs unless I did a mistake. Going to double check.
