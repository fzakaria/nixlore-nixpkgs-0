From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockmate: init at 0.1.0
Date: Thu, 22 Jan 2026 05:58:03 +0000
Message-ID: <481931.rc2715416318@nixpkgs.nixlore.dev>
In-Reply-To: <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
References: <481931@nixpkgs.nixlore.dev> <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481931#discussion_r2715416318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockmate/package.nix b/pkgs/by-name/do/dockmate/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # Skip tests that require a Docker daemon or interactive filesystem access,
> +  # as these are unavailable in the restricted Nix build sandbox.
> +  checkFlags = [
> +    "-skip=TestDockerComposeCommandNoFiles|TestDockerComposeCommandSingleFile|TestDockerComposeCommandMultipleFiles|TestWritingToConfigFile"
> +  ];
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/dockmate";

```suggestion
```
