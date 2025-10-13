From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Mon, 13 Oct 2025 16:12:12 +0000
Message-ID: <451229.rc2426774426@nixpkgs.nixlore.dev>
In-Reply-To: <451229.rc2426294305@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.rc2426294305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2426774426
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rode-central/package.nix b/pkgs/by-name/ro/rode-central/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Applications/RODE\ Central.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

I don’t think we do this for most binary packages, do we? It’s nice for the cache to preserve the sources, for instance (when they’re not unfree).
