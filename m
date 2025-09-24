From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.52
Date: Wed, 24 Sep 2025 11:21:25 +0000
Message-ID: <445754.rc2375439700@nixpkgs.nixlore.dev>
In-Reply-To: <445754.patch.077439dcc119@nixpkgs.nixlore.dev>
References: <445754@nixpkgs.nixlore.dev> <445754.patch.077439dcc119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445754#discussion_r2375439700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/specify-cli/package.nix b/pkgs/by-name/sp/specify-cli/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "specify_cli"
> +  ];
> +
> +  meta = {
> +    description = "A tool to bootstrap your projects for Spec-Driven Development (SDD), part of GitHub Spec Kit";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
