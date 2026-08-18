From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 16:00:05 +0000
Message-ID: <553241.rc3805781524@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805705096@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805705096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805781524
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "autofonce_patch"
> +    "autofonce_config"
> +    "autofonce_misc"
> +    "ez_win32"
> +    "ez_call"
> +  ];
> +
> +  doCheck = true;

For buildDunePackage, I believe so
