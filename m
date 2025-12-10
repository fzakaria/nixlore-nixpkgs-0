From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 10 Dec 2025 12:56:54 +0000
Message-ID: <459211.rc2606564731@nixpkgs.nixlore.dev>
In-Reply-To: <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2606564731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -6,38 +6,47 @@
> [...]
>        "-s"
>        "-w"
> -      "-X ${t}.Version=v${version}"
> +      "-X ${t}.Version=v${finalAttrs.version}"
>        "-X ${t}.Revision=<unknown>"
>      ];
> 
> +  # Workaround for: main module ... does not contain package ...

```suggestion
  # testing framework which we don't need and can't be build as it is an extra go application
```
