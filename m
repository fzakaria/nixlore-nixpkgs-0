From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qb64pe: init at 4.2.0
Date: Thu, 22 Jan 2026 10:58:41 +0000
Message-ID: <464040.rc2716401830@nixpkgs.nixlore.dev>
In-Reply-To: <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
References: <464040@nixpkgs.nixlore.dev> <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464040#discussion_r2716401830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qb64pe/package.nix b/pkgs/by-name/qb/qb64pe/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  # The executable writes into the internal folder and stores settings relative
> +  # to the executable, so we have to run it from a copy in XDG_DATA_HOME
> +  installPhase = ''
> +          runHook preInstall

Please intend with 2 spaces per level
