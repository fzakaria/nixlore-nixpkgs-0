From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 19:50:39 +0000
Message-ID: <459872.rc2515530285@nixpkgs.nixlore.dev>
In-Reply-To: <459872.rc2515508477@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.rc2515508477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2515530285
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      --add-flags "--disable-breakpad" \
> +      --add-flags "--disable-background-networking" \
> +      --add-flags "--enable-features=UseOzonePlatform"
> +
> +    runHook postInstall
> +  '';
> +
> +  dontPatchELF = false;

I'll commit again and squash it
