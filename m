From: "lasantosr" <lasantosr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Sat, 04 Oct 2025 07:57:42 +0000
Message-ID: <447785.rc2403839573@nixpkgs.nixlore.dev>
In-Reply-To: <447785.rc2402971348@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev> <447785.rc2402971348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785#discussion_r2403839573
X-GitHub-Login: lasantosr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -11,28 +11,38 @@
> [...]
>      sqlite
>      zlib
>    ];
>  
> +  checkNoDefaultFeatures = true;
> +  checkFeatures = [
> +    "extra-features"
> +  ];

Done, thanks!
