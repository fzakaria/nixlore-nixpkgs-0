From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfmt: init at 0.3.7
Date: Sat, 26 Jul 2025 05:26:56 +0000
Message-ID: <428515.rc2232583751@nixpkgs.nixlore.dev>
In-Reply-To: <428515.patch.ea03f15d3eb1@nixpkgs.nixlore.dev>
References: <428515@nixpkgs.nixlore.dev> <428515.patch.ea03f15d3eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428515#discussion_r2232583751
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

Please generate completion like https://github.com/NixOS/nixpkgs/blob/060293df9b8778fb1e998f0bebcb90daf73c92e6/pkgs/by-name/k6/k6/package.nix#L31
