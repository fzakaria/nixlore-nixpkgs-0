From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotatui: init at 0.36.2
Date: Wed, 11 Feb 2026 09:46:58 +0000
Message-ID: <485901.rc2792319243@nixpkgs.nixlore.dev>
In-Reply-To: <485901.rc2790927900@nixpkgs.nixlore.dev>
References: <485901@nixpkgs.nixlore.dev> <485901.rc2790927900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485901#discussion_r2792319243
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optional withPipewireVisualizer rustPlatform.bindgenHook;
> +
> +  buildInputs = [
> +    alsa-lib
> +    openssl
> +  ]
> +  ++ lib.optional withPipewireVisualizer pipewire;

It should already be enabled by default. `withPipewireVisualizer` defaults to `true`.
