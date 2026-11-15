From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: clean up channel blockers and add reasons
Date: Sun, 15 Nov 2026 20:08:33 +0000
Message-ID: <588573.rc4580018434@nixpkgs.nixlore.dev>
In-Reply-To: <588573.patch.2733a44bbd5b@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev> <588573.patch.2733a44bbd5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573#discussion_r4580018434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -118,51 +114,56 @@ let
> [...]
> +          # Sanity
>            jobs.release-checks
> +          # Hydra Debuging
>            jobs.metrics
> +          # Docs
>            jobs.manual
>          ]
> +        # Bootstraping

```suggestion
        # Bootstrapping
```
