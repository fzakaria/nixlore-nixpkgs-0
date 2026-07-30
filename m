From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eepers: fix build on non-linux platforms
Date: Thu, 30 Jul 2026 21:30:48 +0000
Message-ID: <547393.rc3686373388@nixpkgs.nixlore.dev>
In-Reply-To: <547393.patch.3c097f927691@nixpkgs.nixlore.dev>
References: <547393@nixpkgs.nixlore.dev> <547393.patch.3c097f927691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547393#discussion_r3686373388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
> @@ -74,7 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/tsoding/eepers";
>      changelog = "https://github.com/tsoding/eepers/blob/${finalAttrs.src.rev}/CHANGELOG.txt";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      zinzilulo
> +    ];

This needs to be in its own commit too: `eepers: add zinzilulo to maintainers`.
