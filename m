From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: init at 0.1.5
Date: Sun, 04 Jan 2026 13:14:03 +0000
Message-ID: <475845.rc2659657327@nixpkgs.nixlore.dev>
In-Reply-To: <475845.patch.89c15b53fcae@nixpkgs.nixlore.dev>
References: <475845@nixpkgs.nixlore.dev> <475845.patch.89c15b53fcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475845#discussion_r2659657327
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta =
> +    let
> +      inherit (finalAttrs.src) owner repo tag;

```suggestion
```
This writing style is not concise. It is recommended to directly use `https://github.com/trzsz/tsshd`
