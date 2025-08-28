From: "Gipphe" <Gipphe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: 1.1.0 -> 1.1.2
Date: Thu, 28 Aug 2025 11:19:47 +0000
Message-ID: <431991.rc2307097062@nixpkgs.nixlore.dev>
In-Reply-To: <431991.rc2306919266@nixpkgs.nixlore.dev>
References: <431991@nixpkgs.nixlore.dev> <431991.rc2306919266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431991#discussion_r2307097062
X-GitHub-Login: Gipphe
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

Good catch! Added those options as well.
