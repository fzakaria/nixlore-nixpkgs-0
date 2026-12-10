From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 00:38:13 +0000
Message-ID: <600096.rc4865833433@nixpkgs.nixlore.dev>
In-Reply-To: <600096.patch.165ab7958be5@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.patch.165ab7958be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4865833433
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210003813.7yZy-96rDd5Fm6U9_FwkjM9-H4XO0HEiAQ8pppECOwo@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    udev
> +    libxkbcommon
> +    wayland
> +    libx11
> +    libxcursor
> +    libxi
> +    libxrandr
> +  ];

```suggestion
  buildInputs = [
    alsa-lib
    udev
  ];
```
