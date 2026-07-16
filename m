From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Thu, 16 Jul 2026 17:41:09 +0000
Message-ID: <485482.rc3597673098@nixpkgs.nixlore.dev>
In-Reply-To: <485482.rc3597669008@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.rc3597669008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3597673098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    coveralls
> +    invoke
> +    pillow
> +    requests

Why would a library for measuring test coverage be in dependencies???
