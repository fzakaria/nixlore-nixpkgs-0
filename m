From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:13:18 +0000
Message-ID: <478650.rc2704109180@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704109180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +  version = "3.7.0-unstable-20260112";
> +
> +  # nix run nixpkgs#nix-prefetch-git -- https://github.com/Jojo-Schmitz/MuseScore.git 0b4543baca9b1b70d54cecb33cbf846dabc073d1
> +  src = fetchFromGitHub {
> +    owner = "Jojo-Schmitz";
> +    repo = "MuseScore";
> +    rev = "0b4543baca9b1b70d54cecb33cbf846dabc073d1";
> +    sha256 = "sha256-piOXHKlnfCO1n0kAgeszqa6JVoHgF8B2OF7agpadGKQ=";

```suggestion
    hash = "sha256-piOXHKlnfCO1n0kAgeszqa6JVoHgF8B2OF7agpadGKQ=";
```
