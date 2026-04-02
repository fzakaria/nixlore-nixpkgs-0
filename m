From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Thu, 02 Apr 2026 00:34:37 +0000
Message-ID: <503451.rc3025304674@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3019905150@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3019905150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3025304674
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    libxcb-util
> +    libxcb-wm
> +    zlib
> +  ];
> +
> +  strictDeps = true;
> +
> +  dontBuild = true;

> Is this needed? Does it automatically skip?

It does skip; I realize I wasn't checking for this properly at first. Thanks for the heads up! I removed those redundant lines and similar in `pkgs/by-name/bi/bitwig-studio6/package.nix` in the latest push.
