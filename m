From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:37:44 +0000
Message-ID: <544112.rc4160230200@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160230200
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +  # Had to regenerate the `package-lock.json` for multiple reasons.
> +  # See : https://github.com/NixOS/nixpkgs/pull/544112#issuecomment-5090453449
> +  postPatch = ''
> +    cp ${./package-lock-fixed.json} package-lock.json
> +  '';
> +
> +  nativeBuildInputs = [
> +    makeWrapper

Usually `makeBinaryWrapper` is preferred over `makeWrapper`
