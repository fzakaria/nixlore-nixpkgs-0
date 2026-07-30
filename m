From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab-git: 0.52.0 -> 0.54.0
Date: Thu, 30 Jul 2026 14:15:38 +0000
Message-ID: <547220.rc3683432185@nixpkgs.nixlore.dev>
In-Reply-To: <547220.patch.8527eb4cce1a@nixpkgs.nixlore.dev>
References: <547220@nixpkgs.nixlore.dev> <547220.patch.8527eb4cce1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547220#discussion_r3683432185
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-git-core/default.nix b/pkgs/development/python-modules/jupyterlab-git-core/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pythonImportsCheck = [ "jupyterlab_git_core" ];
> +
> +  meta = {
> +    description = "Core package for the JupyterLab Git extension";
> +    homepage = "https://github.com/jupyterlab/jupyterlab-git";
> +    changelog = "https://github.com/jupyterlab/jupyterlab-git/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ chiroptical ];

@chiroptical
