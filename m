From: "Dageus" <Dageus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curd: init at 2.0.2
Date: Fri, 24 Jul 2026 18:18:32 +0000
Message-ID: <545259.rc3647339372@nixpkgs.nixlore.dev>
In-Reply-To: <545259.rc3647087733@nixpkgs.nixlore.dev>
References: <545259@nixpkgs.nixlore.dev> <545259.rc3647087733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545259#discussion_r3647339372
X-GitHub-Login: Dageus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curd/package.nix b/pkgs/by-name/cu/curd/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +        lib.makeBinPath [
> +          mpv
> +          rofi
> +          ueberzugpp
> +        ]
> +      }
> +  '';
> +

The pattern the developer used is indeed a bit finnicky (i.e. depending on the existence `curd_version` file for running), but this mock pattern taught me something new, thanks!
