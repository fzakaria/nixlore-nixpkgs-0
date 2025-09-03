From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.75.0 -> 2.77.0
Date: Wed, 03 Sep 2025 06:35:36 +0000
Message-ID: <439522.rc2317909025@nixpkgs.nixlore.dev>
In-Reply-To: <439522.rc2317907290@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev> <439522.rc2317907290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522#discussion_r2317909025
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -138,6 +139,37 @@ let
>          done
>        '';
>    };
> +
> +  azure-mgmt-resource-all = py.pkgs.buildPythonPackage {

and maybe add a comment why this is needed/what the issue was and linking to this or the other pr.
