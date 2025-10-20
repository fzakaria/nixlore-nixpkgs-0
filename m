From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 21:52:38 +0000
Message-ID: <453976.rc2446218473@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2446119170@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2446119170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446218473
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [ regex ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "lb_matching_tools" ];
> +
> +  passthru.updateScript = nix-update-script { };

I indeed have imagined that and hope it to be the future. At that point, I would prefer only putting something when a change from default needs to be made.

> I also think it would be nice if we started doing this for more builders

It is to some degree. I can't remember every time I've run into it, but for example, vscode extensions.
