From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 12:15:06 +0000
Message-ID: <553241.rc3812836223@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805711218@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805711218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3812836223
X-GitHub-Login: sempiternal-aurora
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

I'm just not sure what's best to place there. It hasn't had a release for 3 years, would `unstableGitUpdater` be appropriate, or will the normal `nix-update-script` work and just wait till there's a new release?
