From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 4.2.4 -> 4.3.2
Date: Sun, 14 Dec 2025 23:26:55 +0000
Message-ID: <465304.rc2617591060@nixpkgs.nixlore.dev>
In-Reply-To: <465304.patch.d882a66eccb5@nixpkgs.nixlore.dev>
References: <465304@nixpkgs.nixlore.dev> <465304.patch.d882a66eccb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465304#discussion_r2617591060
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bstring/package.nix b/pkgs/by-name/bs/bstring/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "Better String Library for C";
> +    homepage = "https://github.com/msteinert/bstring";

```suggestion
    homepage = "https://github.com/msteinert/bstring";
    changelog = "https://github.com/msteinert/bstring/releases/tag/v${finalAttrs.version}";
```
