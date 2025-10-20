From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] still: init at 0.0.7
Date: Mon, 20 Oct 2025 15:53:54 +0000
Message-ID: <453779.rc2445427791@nixpkgs.nixlore.dev>
In-Reply-To: <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
References: <453779@nixpkgs.nixlore.dev> <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453779#discussion_r2445427791
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pkg-config,
> +  pixman,
> +  kdePackages,
> +  wayland-scanner,
> +  scdoc,
> +}:
> +
> +stdenv.mkDerivation rec {

replace `rec` with `finalAttrs` or `let` ... `in`
