From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixdatifier, nixdatifier-cli: init at 2.2.0
Date: Sat, 14 Nov 2026 01:16:51 +0000
Message-ID: <574161.rc4570505253@nixpkgs.nixlore.dev>
In-Reply-To: <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev> <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161#discussion_r4570505253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixdatifier/package.nix b/pkgs/by-name/ni/nixdatifier/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +      fzf
> +      chafa
> +    ])
> +  ];
> +
> +  postInstall = ''
> +    for shell in bash zsh fish; do
> +      ${lib.getExe bash} $out/share/nixdatifier/package/contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell

```suggestion
      bash $out/share/nixdatifier/package/contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
```
