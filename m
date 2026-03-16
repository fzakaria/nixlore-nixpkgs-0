From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: init at 1.0.3
Date: Mon, 16 Mar 2026 13:54:06 +0000
Message-ID: <500286.rc2940533834@nixpkgs.nixlore.dev>
In-Reply-To: <500286.rc2940181205@nixpkgs.nixlore.dev>
References: <500286@nixpkgs.nixlore.dev> <500286.rc2940181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500286#discussion_r2940533834
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  env.NIX_LDFLAGS = toString [
> +    "-lX11"
> +    "-lXext"
> +    "-lXcursor"
> +    "-lXinerama"
> +    "-lXrandr"
> +  ];
> +  installPhase = ''

Good catch!
How did you find out?
