From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Wed, 18 Feb 2026 08:01:50 +0000
Message-ID: <490997.rc2820877493@nixpkgs.nixlore.dev>
In-Reply-To: <490997.rc2814312047@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.rc2814312047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2820877493
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pkg-config
> +    installShellFiles
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    dbus
> +  ];

@pbek @NixOS/darwin-maintainers can help (or you can  restrict `meta.platforms` to just Linux and then ask anyone from the Darwin maintainers group to add Darwin support). In this case, I suggested including support directly because it was a tiny change.
