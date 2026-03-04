From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Wed, 04 Mar 2026 14:33:06 +0000
Message-ID: <491888.rc2884132798@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2883750268@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2883750268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2884132798
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    libunwind
> +  ]
> +  ++ mpv-unwrapped.buildInputs;
> +
> +  env.NIX_LDFLAGS = "-rpath-link ${libwebrtcRpath}";
> +  env.COMMET_PROD = 1;
> +
> +  targetFlutterPlatform = "linux";

Indeed, but considering commet also supports web and macos, I think it might better to leave this here for clarity.
As for now this pr only supports linux.
