From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.more-overview-stats: init at 2.1-unstable-2025-02-17
Date: Wed, 20 May 2026 21:46:09 +0000
Message-ID: <519997.rc3277379509@nixpkgs.nixlore.dev>
In-Reply-To: <519997.patch.72fa2d9c1170@nixpkgs.nixlore.dev>
References: <519997@nixpkgs.nixlore.dev> <519997.patch.72fa2d9c1170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519997#discussion_r3277379509
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/more-overview-stats/default.nix b/pkgs/by-name/an/anki/addons/more-overview-stats/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "patrick-mahnkopf";
> +    repo = "Anki_More_Overview_Stats";
> +    rev = "239dccd68e2cc9e845b78947f6426b47a05582ea";
> +    hash = "sha256-I5FjE7h2CaHzUuPFSK8DA91CJB+ngBs8ZF1UJo9gdNM=";
> +  };
> +  passthru.updateScript = unstableGitUpdater { };
> +  meta = {
> +    description = "Extending Anki's default overview screen with more statistics";

```suggestion
    description = "Extend Anki's default overview screen with more statistics";
```
