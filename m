From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl-tui: init at 2026.3.13
Date: Mon, 13 Jul 2026 17:47:28 +0000
Message-ID: <541191.rc3572900673@nixpkgs.nixlore.dev>
In-Reply-To: <541191.patch.849d483b8976@nixpkgs.nixlore.dev>
References: <541191@nixpkgs.nixlore.dev> <541191.patch.849d483b8976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541191#discussion_r3572900673
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batctl-tui/package.nix b/pkgs/by-name/ba/batctl-tui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  meta = {
> +    description = "Battery charge threshold manager for Linux laptops";
> +    homepage = "https://github.com/Ooooze/batctl";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
```

i saw it builds on darwin but i assume it doesnt work
