From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Sun, 07 Dec 2025 19:33:59 +0000
Message-ID: <459939.rc2596544085@nixpkgs.nixlore.dev>
In-Reply-To: <459939.rc2536227710@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev> <459939.rc2536227710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#discussion_r2596544085
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    (fetchFromGitHub {
> +      owner = "Ajatt-Tools";
> +      repo = "learn-now-button";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-ebGMrEfDV9ZWtrV2AjiaNd7WMeNBHlaOBE2xL1x0nWs=";
> +      fetchSubmodules = true;
> +    })
> +    # HACK: https://github.com/NixOS/nixpkgs/issues/195117

It likely may be a mistake, since on GitHub, cloning repos with SSH requires authentication.
