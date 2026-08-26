From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: init at 1.0.0
Date: Wed, 26 Aug 2026 03:38:10 +0000
Message-ID: <556378.rc3859445914@nixpkgs.nixlore.dev>
In-Reply-To: <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
References: <556378@nixpkgs.nixlore.dev> <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556378#discussion_r3859445914
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # Tests are written against internal dev-channel configuration and fail
> +  # when built with the channel-prod feature
> +  doCheck = false;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +

could you add https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md ?
