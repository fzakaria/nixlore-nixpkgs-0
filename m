From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] teams/radicle: init
Date: Wed, 25 Mar 2026 13:13:41 +0000
Message-ID: <503028.rc2988141310@nixpkgs.nixlore.dev>
In-Reply-To: <503028.patch.f94361f7371c@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev> <503028.patch.f94361f7371c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028#discussion_r2988141310
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -171,11 +171,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [
> -      amesgen
> -      lorenzleutgeb
> -      defelo
> -    ];
> +    teams = [ lib.teams.radicle ];
> +    maintainers = with lib.maintainers; [ amesgen ];

```suggestion
```

Due to sad circumstances. See https://www.tweag.io/blog/2025-12-16-in-memoriam-amesgen/.
