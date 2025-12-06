From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Sat, 06 Dec 2025 23:33:02 +0000
Message-ID: <459939.rc2595660691@nixpkgs.nixlore.dev>
In-Reply-To: <459939.rc2536227710@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev> <459939.rc2536227710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#discussion_r2595660691
X-GitHub-Login: hey2022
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

Is this something to be fixed in upstream though? The problem is with nix's handling of ssh submodules https://github.com/NixOS/nixpkgs/issues/195117 but this shouldn't be a problem from upstream.
