From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Festival support with modules programs and service
Date: Tue, 30 Jun 2026 07:00:31 +0000
Message-ID: <536089.rc3496774008@nixpkgs.nixlore.dev>
In-Reply-To: <536089.rc3487947285@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev> <536089.rc3487947285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089#discussion_r3496774008
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/festival/package.nix b/pkgs/by-name/fe/festival/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +    })
> +  ];
> +
> +  freebsoftUtilsSrc = fetchFromGitHub {
> +    owner = "brailcom";
> +    repo = "festival-freebsoft-utils";
> +    # current master, 2026-06-21
> +    # it is a commit from February 11, 2013

the latter i think could be answered by running https://github.com/nix-community/nixpkgs-update on it
