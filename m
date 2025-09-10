From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 10 Sep 2025 20:40:07 +0000
Message-ID: <441878.rc2337844149@nixpkgs.nixlore.dev>
In-Reply-To: <441878@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2337844149
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    mkdir $out
> +    cp themes/material_you.yaml $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.entrypoint = "material_you.yaml";

IMO this isn't required like it is for custom lovelace modules.
