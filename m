From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 22:29:34 +0000
Message-ID: <548530.rc3716626376@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3716626376
X-GitHub-Login: diogotcorreia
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

This is just testing the django version 🤔 
Doesn't seem at all relevant to testing this application, especially given how many errors it throws due to connection errors to psql and redis.

I'd say you can remove it
