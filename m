From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Fri, 21 Aug 2026 07:21:57 +0000
Message-ID: <553922.rc3828204523@nixpkgs.nixlore.dev>
In-Reply-To: <553922.rc3827995938@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.rc3827995938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3828204523
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
> @@ -39,8 +41,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Jupyter protocol implementation and client libraries";
>      homepage = "https://github.com/jupyter/jupyter_client";
> -    changelog = "https://github.com/jupyter/jupyter_client/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/jupyter/jupyter_client/blob/v${finalAttrs.version}/CHANGELOG.md";

Unfortunately this doesn't work here because `src` is `fetchPypi`.
