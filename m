From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-mcp-gateway: init at v0.36.0
Date: Mon, 11 May 2026 04:39:35 +0000
Message-ID: <482712.rc3216387913@nixpkgs.nixlore.dev>
In-Reply-To: <482712.r4260773317@nixpkgs.nixlore.dev>
References: <482712@nixpkgs.nixlore.dev> <482712.r4260773317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482712#discussion_r3216387913
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-mcp-gateway/package.nix b/pkgs/by-name/do/docker-mcp-gateway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +      The plugin enables secure access to various services and APIs through Docker containers,
> +      with support for secret management and OAuth authentication flows.
> +    '';
> +    homepage = "https://github.com/docker/mcp-gateway";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

New packages without maintainers are not accepted; please add yourself by following the instructions in [maintainers/README.md](https://github.com/NixOS/Nixpkgs/tree/master/maintainers/README.md).
