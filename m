From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 21:27:10 +0000
Message-ID: <564869.rc4087474578@nixpkgs.nixlore.dev>
In-Reply-To: <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev> <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4087474578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -70,6 +75,25 @@ in
> [...]
>        description = ''
>          List of provider names for which dependencies will be installed.
> +
> +        Providers that rely on shared provider credentials (e.g. `spotify`,
> +        `qobuz`, `apple_music`, `theaudiodb`, `fanarttv`) already work out of
> +        the box: the package bundles the same "app variables" shipped in the
> +        official Music Assistant release wheel (see
> +        `pkgs/by-name/mu/music-assistant/package.nix`).

```suggestion
        Providers that rely on shared provider credentials (e.g. `spotify`, `qobuz`, `apple_music`, `theaudiodb`, `fanarttv`)
        work out of the box as we bundle the upstream "app variables" shipped in the official Music Assistant release wheel.
```
