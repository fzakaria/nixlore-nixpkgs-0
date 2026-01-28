From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockmate: init at 0.1.0
Date: Wed, 28 Jan 2026 05:07:26 +0000
Message-ID: <481931.rc2734877733@nixpkgs.nixlore.dev>
In-Reply-To: <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
References: <481931@nixpkgs.nixlore.dev> <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481931#discussion_r2734877733
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockmate/package.nix b/pkgs/by-name/do/dockmate/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  checkFlags = [
> +    "-skip=TestDockerComposeCommandNoFiles|TestDockerComposeCommandSingleFile|TestDockerComposeCommandMultipleFiles|TestWritingToConfigFile"
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Terminal-based Docker container manager that actually works";

```suggestion
    changelog = "https://github.com/shubh-io/DockMate/releases/tag/${src.tag}";
    description = "Terminal-based Docker container manager that actually works";
```
