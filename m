From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar: init at 6.9.5
Date: Sun, 09 Nov 2025 09:46:35 +0000
Message-ID: <459834.rc2507788833@nixpkgs.nixlore.dev>
In-Reply-To: <459834.rc2507300614@nixpkgs.nixlore.dev>
References: <459834@nixpkgs.nixlore.dev> <459834.rc2507300614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459834#discussion_r2507788833
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunar/package.nix b/pkgs/by-name/lu/lunar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Defacto app for controlling monitors";
> +    homepage = "https://lunar.fyi/";
> +    changelog = "https://github.com/alin23/Lunar/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.unfree;

I know. I'm just not sure if I should set the license here to MIT because the current source isn't what is in the binary, resp. contains paid features not visible in this repo. See my other comment about building from source.
