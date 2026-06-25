From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fracjson: init at cli-v1.0.1
Date: Thu, 25 Jun 2026 08:53:38 +0000
Message-ID: <508724.rc3473092830@nixpkgs.nixlore.dev>
In-Reply-To: <508724.r4569373584@nixpkgs.nixlore.dev>
References: <508724@nixpkgs.nixlore.dev> <508724.r4569373584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508724#discussion_r3473092830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fracjson/package.nix b/pkgs/by-name/fr/fracjson/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-JdCDL6kTGUT2bgKLXw9aHThuSNxeSOtFm2besvFw814=";
> +  };
> +
> +  projectFile = "Cli/Cli.csproj";
> +  nugetDeps = ./deps.json;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

Can't we use a never version?
