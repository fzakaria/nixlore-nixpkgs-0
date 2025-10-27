From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: 3.11.3 -> 3.12.0
Date: Mon, 27 Oct 2025 23:33:13 +0000
Message-ID: <456297.rc2467444290@nixpkgs.nixlore.dev>
In-Reply-To: <456297.rc2467421333@nixpkgs.nixlore.dev>
References: <456297@nixpkgs.nixlore.dev> <456297.rc2467421333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456297#discussion_r2467444290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -36,16 +36,25 @@
> [...]
>      owner = "keras-team";
>      repo = "keras";
>      tag = "v${version}";
> -    hash = "sha256-J/NPLR9ShKhvHDU0/NpUNp95RViS2KygqvnuDHdwiP0=";
> +    hash = "sha256-xuCxeQD8NAn7zlqCG+GyFjL6NlnIkGie+4GxzLGsyUg=";
>    };
>  
> +  # Use a raw string to prevent LaTeX codes from being interpreted as escape sequences.

Opened https://github.com/keras-team/keras/pull/21790 and added a link in the derivation.
