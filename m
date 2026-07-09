From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Thu, 09 Jul 2026 12:54:42 +0000
Message-ID: <539969.rc3551716126@nixpkgs.nixlore.dev>
In-Reply-To: <539969.patch.e69e968e3445@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev> <539969.patch.e69e968e3445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969#discussion_r3551716126
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
> @@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
>      homepage = "https://github.com/wlrfx/scenefx";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ yvnth ];

Oh, I was under the impression I had already added myself as a maintainer in the past. 

If you would like another maintainer, feel free to add me as well :)
