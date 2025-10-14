From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseofwar, curseofwar-sdl: move to by-name, modernize
Date: Tue, 14 Oct 2025 08:48:56 +0000
Message-ID: <451040.rc2428398484@nixpkgs.nixlore.dev>
In-Reply-To: <451040.patch.45c827878bd4@nixpkgs.nixlore.dev>
References: <451040@nixpkgs.nixlore.dev> <451040.patch.45c827878bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451040#discussion_r2428398484
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curseofwar/package.nix b/pkgs/by-name/cu/curseofwar/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # force platform's cc on darwin, otherwise gcc is used
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  meta = {
> +    description = "Fast-paced action strategy game";
> +    homepage = "https://a-nikolaev.github.io/curseofwar/";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
