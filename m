From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.3-10521
Date: Tue, 13 Jan 2026 18:22:03 +0000
Message-ID: <479735.rc2687564288@nixpkgs.nixlore.dev>
In-Reply-To: <479735.patch.f8dd1c275605@nixpkgs.nixlore.dev>
References: <479735@nixpkgs.nixlore.dev> <479735.patch.f8dd1c275605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479735#discussion_r2687564288
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    icu66
> +    libxml2
> +    libuuid
> +  ];
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

```suggestion
```
I think you can replace this with `autoreconfHook` in `nativeBuildInputs`
