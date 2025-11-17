From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Mon, 17 Nov 2025 15:13:57 +0000
Message-ID: <461163.rc2534480632@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2534480632
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "dev"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "libsdl-org";
> +    repo = "SDL_shadercross";
> +    rev = "3e572c3219ea438bff849cebea34f3aad7e1859b";
> +    hash = "sha256-m1A6JrNKLNXQWEBXYJOK7eQE1+BhhJIqOiKGrRrLxi0=";

You need to regenerate hashes of fixed output derivations after changing arguments.

```suggestion
    hash = "sha256-2kpW4AN5eYPY3GxxDpH++nVHtBhSVv5FM2X4I+F2iAU=";
```
