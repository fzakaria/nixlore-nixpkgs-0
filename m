From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Mon, 19 Oct 2026 13:33:03 +0000
Message-ID: <547296.rc4314428163@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4314428163
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +}:
> +let
> +  version = "2.5.4";
> +  src = fetchFromGitHub {
> +    owner = "ChrisDKN";
> +    repo = "Amethyst-Mod-Manager";
> +    tag = "v${version}";
> +    hash = "sha256-woExKlJqONLSGg4BjyZzZg13IxTIonpgENChsryZVLY=";

```suggestion
    hash = "sha256-8bUKZ7RsR7X6ZXnU3R1JhbQW/jObBKrjCsNwoQK9+AI=";
```
