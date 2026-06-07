From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Sun, 07 Jun 2026 19:53:07 +0000
Message-ID: <529086.rc3369984282@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3369961159@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3369961159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3369984282
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -2,42 +2,56 @@
> [...]
> +    pathspec
> +    pluggy
> +    trove-classifiers
>    ];
>  
> +  dependencies = [ python-dateutil ];
> +
>    nativeCheckInputs = [

This package doesn't output anything to `bin` only `lib` so i'm not sure what to put for the command to check the version.
