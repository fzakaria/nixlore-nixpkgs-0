From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: migrate to pyproject and modernize packaging
Date: Fri, 28 Nov 2025 09:36:51 +0000
Message-ID: <465788.rc2571000415@nixpkgs.nixlore.dev>
In-Reply-To: <465788.rc2570222075@nixpkgs.nixlore.dev>
References: <465788@nixpkgs.nixlore.dev> <465788.rc2570222075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465788#discussion_r2571000415
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
> @@ -38,13 +38,13 @@ buildPythonApplication rec {
> [...]
>      grub2
> -    termcolor
> -    wxpython
> -    six
> +    python3Packages.termcolor
> +    python3Packages.wxpython
> +    python3Packages.six
>    ];

The bot is right
