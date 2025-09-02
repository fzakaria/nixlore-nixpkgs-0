From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Tue, 02 Sep 2025 08:13:29 +0000
Message-ID: <439443.rc2315283586@nixpkgs.nixlore.dev>
In-Reply-To: <439443.rc2315254066@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev> <439443.rc2315254066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#discussion_r2315283586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crewai/package.nix b/pkgs/by-name/cr/crewai/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ];
> +
> +  dontUsePythonImportsCheck = true;
> +  pythonImportsCheck = [ "crewai" ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

Please, don't mark threads as resolved before they actually are. As of right now, this has not been addressed.
