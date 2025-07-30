From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paq: init at 1.1.1
Date: Wed, 30 Jul 2025 01:34:58 +0000
Message-ID: <429234.rc2241346358@nixpkgs.nixlore.dev>
In-Reply-To: <429234.rc2239877466@nixpkgs.nixlore.dev>
References: <429234@nixpkgs.nixlore.dev> <429234.rc2239877466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429234#discussion_r2241346358
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paq/package.nix b/pkgs/by-name/pa/paq/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "gregl83";
> +    repo = "paq";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-oB805M37oLLV2Nttchwzd6V2AUqCo8JFhj6Mfg/JfH0=";
> +  };
> +
> +  cargoHash = "sha256-ziYcaUGYxp+gR5v/yxQElNGLugo3bJtjVwCaHiFkMpw=";
> +

Thanks for the feedback! See 37b3b2616ff5b3e78ade329db98f4a160b3fea7d for my attempt at implementing these.
