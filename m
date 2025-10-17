From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocaia: init at 0.9.0
Date: Fri, 17 Oct 2025 14:30:09 +0000
Message-ID: <452598.rc2440228165@nixpkgs.nixlore.dev>
In-Reply-To: <452598.rc2437485895@nixpkgs.nixlore.dev>
References: <452598@nixpkgs.nixlore.dev> <452598.rc2437485895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452598#discussion_r2440228165
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "manipuladordedados";
> +    repo = "tocaia";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +

done
