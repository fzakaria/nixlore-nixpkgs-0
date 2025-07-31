From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Thu, 31 Jul 2025 18:04:19 +0000
Message-ID: <429517.rc2246053151@nixpkgs.nixlore.dev>
In-Reply-To: <429517.rc2245998958@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.rc2245998958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2246053151
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs = [
> +    gnumake
> +    pkg-config
> +    rubyPackages.sass
> +    installShellFiles
> +    wrapGAppsHook3
> +  ];
> +

Oops, missed that one. Applied
