From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Thu, 31 Jul 2025 16:35:45 +0000
Message-ID: <429517.rc2245870596@nixpkgs.nixlore.dev>
In-Reply-To: <429517.rc2245001958@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.rc2245001958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2245870596
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +          lib.makeBinPath [
> +            tor
> +            mumble
> +          ]
> +        }
> +  '';
> +
> +  enableParallelBuilding = true;

Thank you! I applied your changes and put you as co-author.
