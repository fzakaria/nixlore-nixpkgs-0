From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfmt: init at 0.3.7
Date: Sat, 26 Jul 2025 06:04:59 +0000
Message-ID: <428515.rc2232596449@nixpkgs.nixlore.dev>
In-Reply-To: <428515.rc2232583751@nixpkgs.nixlore.dev>
References: <428515@nixpkgs.nixlore.dev> <428515.rc2232583751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428515#discussion_r2232596449
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockerfmt/package.nix b/pkgs/by-name/do/dockerfmt/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "reteps";
> +    repo = "dockerfmt";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-cNxPe0LOZyUxyw43fmTQeoxvXcT9K+not/3SvChBSx4=";
> +  };
> +
> +  vendorHash = "sha256-fLGgvAxSAiVSrsnF7r7EpPKCOOD9jzUsXxVQNWjYq80=";
> +

> I tried rebuilding with that line, but tabs aren't completing for me.

You can try adding the store path of `$out/bin` to `PATH`. It might help. Anyway, you should be able to see them in `$out/share`.
