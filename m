From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.5.0 -> 2025.9.0
Date: Sat, 04 Oct 2025 17:58:11 +0000
Message-ID: <448577.rc2404115556@nixpkgs.nixlore.dev>
In-Reply-To: <448577.patch.4af05f918e6c@nixpkgs.nixlore.dev>
References: <448577@nixpkgs.nixlore.dev> <448577.patch.4af05f918e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448577#discussion_r2404115556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -2,37 +2,38 @@
> [...]
> +  ];
> +
>    postPatch = ''
>      # remove code under unfree license
>      rm -r bitwarden_license
>    '';
>  
> -  nodejs = nodejs_20;

Please pin the version we need.
