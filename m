From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: clean up channel blockers and add reasons
Date: Sun, 15 Nov 2026 23:03:16 +0000
Message-ID: <588573.rc4580645189@nixpkgs.nixlore.dev>
In-Reply-To: <588573.patch.2733a44bbd5b@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev> <588573.patch.2733a44bbd5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573#discussion_r4580645189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -118,51 +114,56 @@ let
> [...]
>          (onSupported jobs.tests.pkgs-lib.formats-tests)
> +
> +        # Core
>          (onSupported jobs.stdenv)
> +        (onSupported jobs.nix)
> +        (onSupported jobs.git)
> +
> +        # Darwin required to be prebuilt

I'm not super clear on what you are saying here, could you rephrase?
