From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 23 Sep 2026 04:50:19 +0000
Message-ID: <563730.rc4079125321@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076341122@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076341122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4079125321
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    maintainers = with lib.maintainers; [ OulipianSummer ];
> +    license = with lib.licenses; [
> +      # rhine
> +      gpl3Only
> +
> +      # wayland protocols
> +      mit
> +    ];

I can't be totally sure to be honest, this is another river upstream pattern. River (which, to be fair, may extend w-p, but I'm not sure), declares a double license, so I borrowed that since rhine also declares wp as build dependency. Then again, with this being just the wm, I get the sense we could just drop it down to a single license. So I'll do that.
