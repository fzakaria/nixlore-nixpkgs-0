From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/readme: Simplify nix-direnv setup
Date: Sun, 27 Sep 2026 09:00:13 +0000
Message-ID: <567379.rc4114732534@nixpkgs.nixlore.dev>
In-Reply-To: <567379.patch.9ac6245a0242@nixpkgs.nixlore.dev>
References: <567379@nixpkgs.nixlore.dev> <567379.patch.9ac6245a0242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567379#discussion_r4114732534
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -51,14 +51,16 @@ $ cd /path/to/nixpkgs/doc
> [...]
> -Make sure that your local files aren't added to Git history by adding the following lines to `.git/info/exclude` at the root of the Nixpkgs repository:
> +1. Install [`nix-direnv`](https://search.nixos.org/packages?channel=unstable&query=nix-direnv#show=nix-direnv)
> +1. Set up direnv in the documentation directory:
>  
> -```
> -/**/.envrc
> -/**/.direnv
> -```

Indeed, these are already ignored and don't need to be manually excluded.
