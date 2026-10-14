From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyterhub: 5.5.0 -> 6.0.1
Date: Wed, 14 Oct 2026 17:45:21 +0000
Message-ID: <573357.rc4274253091@nixpkgs.nixlore.dev>
In-Reply-To: <573357.patch.82358ef00bcb@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev> <573357.patch.82358ef00bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357#discussion_r4274253091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
> @@ -55,31 +75,16 @@ buildPythonPackage rec {
> [...]
>    meta = {
>      description = "Authenticate JupyterHub users with common OAuth providers";
>      homepage = "https://github.com/jupyterhub/oauthenticator";
> -    changelog = "https://github.com/jupyterhub/oauthenticator/blob/${version}/docs/source/reference/changelog.md";
> +    changelog = "https://github.com/jupyterhub/oauthenticator/blob/${finalAttrs.version}/docs/source/reference/changelog.md";
>      license = lib.licenses.bsd3;
>      maintainers = [ ];
> +    teams = with lib.teams; [ jupyter ];

Have this in a separate commit please (`python3Packages.oauthenticator: add jupyter to meta.teams`).
