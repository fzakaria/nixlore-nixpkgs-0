From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Wed, 05 Aug 2026 06:37:17 +0000
Message-ID: <548530.rc3718478275@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3716626376@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3716626376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3718478275
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +          REDIS_PORT = "0";
> +        }
> +        ''
> +          dispatcharr-manage --version > $out
> +          grep -q '6\.0\.' $out
> +        '';
> +  };
> +

Done, and decided to implement a bare-minimum module so it is testable.
