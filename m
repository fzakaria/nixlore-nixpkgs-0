From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplot2tikz: init at 0.5.4
Date: Tue, 23 Jun 2026 22:35:24 +0000
Message-ID: <534544.rc3463353851@nixpkgs.nixlore.dev>
In-Reply-To: <534544.rc3463294333@nixpkgs.nixlore.dev>
References: <534544@nixpkgs.nixlore.dev> <534544.rc3463294333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534544#discussion_r3463353851
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplot2tikz/default.nix b/pkgs/development/python-modules/matplot2tikz/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dependencies = [
> +    matplotlib
> +    numpy
> +    pillow
> +    webcolors
> +    typing-extensions
> +  ];
> +

Interesting. I was under the impression that tests were being run by default, and if check inputs were missing I would get a complaint (build error):

> By default tests are run because doCheck = true. Test dependencies, like e.g. the test runner, should be added to nativeCheckInputs.

https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
