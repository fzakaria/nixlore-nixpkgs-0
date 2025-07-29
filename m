From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paq: init at 1.1.1
Date: Tue, 29 Jul 2025 12:38:48 +0000
Message-ID: <429234.rc2239690451@nixpkgs.nixlore.dev>
In-Reply-To: <429234.rc2238502873@nixpkgs.nixlore.dev>
References: <429234@nixpkgs.nixlore.dev> <429234.rc2238502873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429234#discussion_r2239690451
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paq/package.nix b/pkgs/by-name/pa/paq/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-ziYcaUGYxp+gR5v/yxQElNGLugo3bJtjVwCaHiFkMpw=";
> +
> +  meta = {
> +    description = "Hash file or directory recursively";
> +    homepage = "https://github.com/gregl83/paq";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lafrenierejm ];
> +  };

Good catch! Fixed just now in 434eea897504dc529af2617f8f072b774f7e2ce0.
