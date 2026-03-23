From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blazesym: init at 0.2.3
Date: Mon, 23 Mar 2026 01:54:34 +0000
Message-ID: <499136.rc2972482809@nixpkgs.nixlore.dev>
In-Reply-To: <499136.rc2963665771@nixpkgs.nixlore.dev>
References: <499136@nixpkgs.nixlore.dev> <499136.rc2963665771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499136#discussion_r2972482809
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blazesym/package.nix b/pkgs/by-name/bl/blazesym/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "blazesym-c"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 capi/include/blazesym.h "$out/include/blazesym.h"
> +  '';
> +
> +  meta = {

`blazecli` is not built this time. Only blazesysm C library.
