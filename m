From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Fri, 13 Mar 2026 20:52:14 +0000
Message-ID: <497714.rc2933711461@nixpkgs.nixlore.dev>
In-Reply-To: <497714.patch.03a94c158b6f@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev> <497714.patch.03a94c158b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#discussion_r2933711461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quaver/package.nix b/pkgs/by-name/qu/quaver/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "community-driven and open-source competitive vertical scrolling rhythm game with two game modes and online leaderboards";
> +    homepage = "https://quavergame.com";
> +    changelog = "https://github.com/Quaver/Quaver/releases";

```suggestion
    changelog = "https://github.com/Quaver/Quaver/releases/tag/${src.version}";
```
