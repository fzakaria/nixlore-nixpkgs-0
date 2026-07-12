From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ov: 0.51.1 -> 0.54.0, adopt
Date: Sun, 12 Jul 2026 20:01:30 +0000
Message-ID: <540981.rc3567018599@nixpkgs.nixlore.dev>
In-Reply-To: <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
References: <540981@nixpkgs.nixlore.dev> <540981.patch.2fef3bc53877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540981#discussion_r3567018599
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
> @@ -73,7 +73,7 @@ buildGoModule (finalAttrs: {
>      homepage = "https://noborus.github.io/ov";
>      changelog = "https://github.com/noborus/ov/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ Holiu618 ];

This need to be in its own commit: `ov: add Holiu618 to maintainers`.
