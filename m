From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 11:04:26 +0000
Message-ID: <474601.rc2649631257@nixpkgs.nixlore.dev>
In-Reply-To: <474601.rc2649592905@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.rc2649592905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649631257
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    ]
> +    ++ extraUmpvWrapperArgs
> +  );
> +in
> +symlinkJoin {
> +  name = "mpv-with-scripts-${mpv-unwrapped.version}";
> +
> +  # TODO: don't link all mpv outputs and convert package to mpv-unwrapped?

Thank you for noting this.
