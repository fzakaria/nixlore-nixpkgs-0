From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:33:51 +0000
Message-ID: <453976.rc2446278828@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.d8d3f6cabde8@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.d8d3f6cabde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446278828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/troi/default.nix b/pkgs/development/python-modules/troi/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "ListenBrainz' empathic music recommendation/playlisting engine";
> +    homepage = "https://github.com/metabrainz/troi-recommendation-playground";
> +    changelog = "https://github.com/metabrainz/troi-recommendation-playground/releases/tag/v${version}";
> +    license = lib.licenses.gpl2;

Only or Plus?
