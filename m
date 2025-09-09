From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 03:34:10 +0000
Message-ID: <441029.rc2331917059@nixpkgs.nixlore.dev>
In-Reply-To: <441029.rc2331833880@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.rc2331833880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331917059
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    pyradios_1-0-2
> +    zenlog
> +    requests-cache
> +    rich
> +    pick
> +  ];
> +
> +  meta = with lib; {

use lib.maintainers
