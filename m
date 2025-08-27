From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 12:30:40 +0000
Message-ID: <437306.rc2303789296@nixpkgs.nixlore.dev>
In-Reply-To: <437306.rc2303787021@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.rc2303787021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2303789296
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
> @@ -0,0 +1,70 @@
> [...]
> +    attrs
> +    cattrs
> +  ];
> +
> +  preCheck = ''
> +    cd ../../
> +  '';
> +

Yes, otherwise the tests don't run.
