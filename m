From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockmate: init at 0.1.0
Date: Thu, 22 Jan 2026 04:29:25 +0000
Message-ID: <481931.rc2715259715@nixpkgs.nixlore.dev>
In-Reply-To: <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
References: <481931@nixpkgs.nixlore.dev> <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481931#discussion_r2715259715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockmate/package.nix b/pkgs/by-name/do/dockmate/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    tag = "v${version}";
> +    sha256 = "sha256-kepv8jY/hddRpJMhwr55k0R8CPBKtifjrGiRxoIUDXw=";
> +  };
> +
> +  vendorHash = "sha256-/votTA5Rn8beq1PgHpC01D01VjBIwciPVN5eNc8iZRM=";
> +
> +  checkFlags = [
> +    "-skip=TestDockerComposeCommandNoFiles|TestDockerComposeCommandSingleFile|TestDockerComposeCommandMultipleFiles|TestWritingToConfigFile"

add a comment with the reason
