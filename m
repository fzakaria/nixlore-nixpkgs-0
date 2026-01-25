From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sun, 25 Jan 2026 15:45:36 +0000
Message-ID: <483633.rc2725640821@nixpkgs.nixlore.dev>
In-Reply-To: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2725640821
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    inherit (electron.meta) platforms;
> +    description = "Free, open-source alternative to Screen Studio (sort of).";

```suggestion
    description = "Free, open-source alternative to Screen Studio (sort of)";
```
