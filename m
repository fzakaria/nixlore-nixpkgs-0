From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 12 Oct 2026 07:59:57 +0000
Message-ID: <571548.rc4245805026@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5487875443@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5487875443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4245805026
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,254 @@
> [...]
> +  meta = {
> +    mainProgram = "tone3000";
> +    description = "NAM and impulse-response loader integrated with TONE3000";
> +    longDescription = ''
> +      Run tone3000-install-presets once to install the bundled factory presets
> +      into your user preset directory, then restart the standalone application
> +      or reload the plugin. Existing preset files are preserved. The upstream
> +      binaries do not search the Nix store for factory presets.

Maybe we could add one sentence here about the install preset script just for better discoverability.
