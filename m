From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Fri, 15 Aug 2025 20:50:24 +0000
Message-ID: <433654.rc2279865804@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.f4ae5d49c7e2@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.f4ae5d49c7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279865804
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/README.md b/pkgs/by-name/ne/nexusmods-app/vendored/README.md
> @@ -0,0 +1,30 @@
> [...]
> +
> +To add a new game to `games.json`:
> +- Inspect the [nexusmods endpoint][url] to find the game's name and ID
> +- Add the name and ID to `ids.nix`
> +- Run `update.sh`
> +- Commit the result
> +
> +> ![Note]

Typo
```suggestion
> [!Note]
```
