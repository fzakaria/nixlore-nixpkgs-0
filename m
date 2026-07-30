From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eepers: fix build on non-linux platforms
Date: Thu, 30 Jul 2026 22:42:51 +0000
Message-ID: <547393.rc3686758622@nixpkgs.nixlore.dev>
In-Reply-To: <547393.rc3686373388@nixpkgs.nixlore.dev>
References: <547393@nixpkgs.nixlore.dev> <547393.rc3686373388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547393#discussion_r3686758622
X-GitHub-Login: zinzilulo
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

Hi, that is now split into a separate commit.

> This needs to be in its own commit too: `eepers: add zinzilulo to maintainers`.
