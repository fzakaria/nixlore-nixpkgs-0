From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reproto: init at 0.3.6
Date: Fri, 23 Oct 2026 21:56:10 +0000
Message-ID: <572923.rc4364566304@nixpkgs.nixlore.dev>
In-Reply-To: <572923.patch.b6c149d79ab6@nixpkgs.nixlore.dev>
References: <572923@nixpkgs.nixlore.dev> <572923.patch.b6c149d79ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572923#discussion_r4364566304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reproto/package.nix b/pkgs/by-name/re/reproto/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    tree-sitter-language-pack
> +  ]);
> +
> +  postInstall = ''
> +    installShellCompletion --cmd reproto --bash src/reproto/completions.sh
> +  ''

Is bash the only shell supported? Grep around in the repo to see some more examples of shell completion installation.
