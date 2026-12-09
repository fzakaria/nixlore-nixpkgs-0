From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Wed, 09 Dec 2026 23:55:33 +0000
Message-ID: <599798.rc4865481285@nixpkgs.nixlore.dev>
In-Reply-To: <599798.rc4864646672@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev> <599798.rc4864646672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#discussion_r4865481285
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -13,26 +14,31 @@
> [...]
> +  build-system = [
> +    python3.pkgs.uv-build
>    ];
> 
> +  # Upstream pins uv_build version
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"

Thanks for the clarification; I didn't know that.
