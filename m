From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Mon, 08 Jun 2026 07:46:21 +0000
Message-ID: <529086.rc3371535634@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3371474731@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3371474731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3371535634
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,75 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace '"packaging==26.0"' '"packaging>=26.0"' \
> +      --replace '"trove-classifiers==2026.1.14.14"' '"trove-classifiers>=2026.1.14.14"'
> +  '';
> +
>    pythonImportsCheck = [ "croniter" ];
>  
> +  doInstallCheck = true;

fixed
