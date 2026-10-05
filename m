From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 11:16:29 +0000
Message-ID: <569784.rc4183376985@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4183143756@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4183143756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183376985
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headroom-ai/default.nix b/pkgs/development/python-modules/headroom-ai/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +  build-system = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  # The upstream [all] extra covers every supported runtime feature.

LLMs being too liberal with the comments, especially after applying requested changes…
