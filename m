From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cmudict: init at 1.1.1
Date: Wed, 27 Aug 2025 19:56:58 +0000
Message-ID: <437632.rc2305167198@nixpkgs.nixlore.dev>
In-Reply-To: <437632.patch.5fc0353343ad@nixpkgs.nixlore.dev>
References: <437632@nixpkgs.nixlore.dev> <437632.patch.5fc0353343ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437632#discussion_r2305167198
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A versioned python wrapper package for The CMU Pronouncing Dictionary data files";
> +    homepage = "https://pypi.org/project/cmudict/";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ sandarukasa ];
> +    mainProgram = "cmudict";

This is not an application and it doesn't have an executable
```suggestion
```
