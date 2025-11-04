From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Tue, 04 Nov 2025 21:53:46 +0000
Message-ID: <447832.rc2492147662@nixpkgs.nixlore.dev>
In-Reply-To: <447832.rc2405793186@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev> <447832.rc2405793186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#discussion_r2492147662
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -223,6 +223,15 @@ checkConfigError 'A definition for option .* is not of type .path in the Nix sto
>  checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: ".*/store/.links"' config.pathInStore.bad4 ./types.nix
>  checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/foo/bar"' config.pathInStore.bad5 ./types.nix
>  
> +# types.externalPath
> +checkConfigOutput '".*/foo/bar"' config.externalPath.ok1 ./types.nix

Yeah i should have been more explicit... Not sure what thought was in my mind back then. I dont see a problem now.
