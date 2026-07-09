From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: enable upstream system tests
Date: Thu, 09 Jul 2026 15:10:48 +0000
Message-ID: <519044.rc3552705801@nixpkgs.nixlore.dev>
In-Reply-To: <519044.rc3515439781@nixpkgs.nixlore.dev>
References: <519044@nixpkgs.nixlore.dev> <519044.rc3515439781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519044#discussion_r3552705801
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shadow/system.nix b/nixos/tests/shadow/system.nix
> @@ -0,0 +1,242 @@
> [...]
> +      pyyaml
> +    ];
> +    postInstall = ''
> +      rm -f $out/lib/python*/site-packages/requirements.txt
> +    '';
> +  };
> +
> +  pytest-ticket = pkgs.python3Packages.buildPythonPackage {

I've created separate PRs to add these packages:

- https://github.com/NixOS/nixpkgs/pull/539953
- https://github.com/NixOS/nixpkgs/pull/539958
