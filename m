From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Wed, 22 Jul 2026 20:55:34 +0000
Message-ID: <438978.rc3633740630@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc3633706557@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc3633706557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r3633740630
X-GitHub-Login: Aceroph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    gtk2

is gtk3/4 backwards compatible? what if theres deprecated methods being used?
