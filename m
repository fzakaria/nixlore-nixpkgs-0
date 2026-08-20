From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Thu, 20 Aug 2026 16:36:31 +0000
Message-ID: <554009.rc3823490141@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc3816976016@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc3816976016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3823490141
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +  };
> +  config =
> +    let
> +      cfg = config.programs.vlc;
> +    in
> +    {
> +      assertions = [ ];

Thanks, applied.
