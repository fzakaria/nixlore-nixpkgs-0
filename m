From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 21:11:38 +0000
Message-ID: <453976.rc2446135480@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2446119170@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2446119170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446135480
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

I like being explicit. This shows at a glance that it has an update script and it's supposed to work rather than it just happens to work.
