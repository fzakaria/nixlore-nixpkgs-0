From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 13:26:02 +0000
Message-ID: <466777.rc2577072841@nixpkgs.nixlore.dev>
In-Reply-To: <466777.rc2576682840@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.rc2576682840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2577072841
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "BASEDIR=$(out)"
> +    "CFGDIR=.config/mvoice"
> +    "DEBUG=false"
> +    "USE44100=false"
> +    "USE_DHT=true"
> +  ];
> +
> +  meta = with lib; {

will fix. Thanks.
