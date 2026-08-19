From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 12:29:06 +0000
Message-ID: <553241.rc3812929769@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805711218@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805711218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3812929769
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "autofonce_config"
> +    "autofonce_misc"
> +    "ez_win32"
> +    "ez_call"
> +  ];
> +
> +  doCheck = true;
> +

i think its fine bc for a lot of ocaml packages, there isn't a update script set but ryan bot still keeps bumping them (and a lot of times the changes are incorrect, some ocaml package bump need special attention)
