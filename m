From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: 1.1.0 -> 1.1.2
Date: Thu, 28 Aug 2025 10:06:37 +0000
Message-ID: <431991.rc2306919266@nixpkgs.nixlore.dev>
In-Reply-To: <431991.patch.a445b39ef711@nixpkgs.nixlore.dev>
References: <431991@nixpkgs.nixlore.dev> <431991.patch.a445b39ef711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431991#discussion_r2306919266
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
> @@ -2,35 +2,44 @@
> [...]
> +  catppuccin-whiskers,
>    kdePackages,
>    flavor ? "mocha",
> +  accent ? "mauve",
>    font ? "Noto Sans",
>    fontSize ? "9",
>    background ? null,
>    loginBackground ? false,

```suggestion
  loginBackground ? false,
  userIcon ? false,
  clockEnabled ? true,
```

these should also receive implementations in the build too. see https://github.com/catppuccin/nix/commit/227c41fd57210559a05720bece5453369d7abe0f for how we did it upstream
