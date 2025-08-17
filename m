From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmagnifier: init at unstable-2025-05-16
Date: Sun, 17 Aug 2025 21:42:31 +0000
Message-ID: <434540.rc2281030940@nixpkgs.nixlore.dev>
In-Reply-To: <434540.patch.9d8255d7fe7f@nixpkgs.nixlore.dev>
References: <434540@nixpkgs.nixlore.dev> <434540.patch.9d8255d7fe7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434540#discussion_r2281030940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmagnifier/package.nix b/pkgs/by-name/hy/hyprmagnifier/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libxkbcommon
> +    pango
> +    libjpeg
> +    hyprutils
> +  ];
> +
> +  meta = {
> +    description = "A wlroots-compatible Wayland magnifier that does not suck";

```suggestion
    description = "wlroots-compatible Wayland magnifier that does not suck";
```
