From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprdynamicmonitors: init at 1.4.0
Date: Wed, 14 Jan 2026 06:42:58 +0000
Message-ID: <479383.rc2689158439@nixpkgs.nixlore.dev>
In-Reply-To: <479383.rc2689100642@nixpkgs.nixlore.dev>
References: <479383@nixpkgs.nixlore.dev> <479383.rc2689100642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479383#discussion_r2689158439
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprdynamicmonitors/package.nix b/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.Version=${finalAttrs.version}"
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.Commit=unknown"
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

It's suggested in the [docs](https://github.com/NixOS/nixpkgs/blob/e5de71f7c5c77023203b4289971c65ca4803007f/doc/hooks/installShellFiles.section.md?plain=1#L134) for installShellFiles. It should help with cross-compilation.
