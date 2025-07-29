From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paq: init at 1.1.1
Date: Tue, 29 Jul 2025 13:41:54 +0000
Message-ID: <429234.rc2239877466@nixpkgs.nixlore.dev>
In-Reply-To: <429234.patch.37b3b2616ff5@nixpkgs.nixlore.dev>
References: <429234@nixpkgs.nixlore.dev> <429234.patch.37b3b2616ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429234#discussion_r2239877466
X-GitHub-Login: ethancedwards8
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

add versionCheckHook, nix-update-script
