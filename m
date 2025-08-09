From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musializer: init at alpha2
Date: Sat, 09 Aug 2025 03:55:49 +0000
Message-ID: <431986.rc2264446913@nixpkgs.nixlore.dev>
In-Reply-To: <431986.rc2264015507@nixpkgs.nixlore.dev>
References: <431986@nixpkgs.nixlore.dev> <431986.rc2264015507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431986#discussion_r2264446913
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musializer/package.nix b/pkgs/by-name/mu/musializer/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +let
> +  xorgDeps = with xorg; [
> +    libX11
> +    libXcursor
> +    libXrandr
> +    libXinerama
> +    libXi
> +  ];

Do you mean this?

```nix
  xorgDeps = [
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXi
  ];
```
