From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 10 Dec 2025 13:25:03 +0000
Message-ID: <459211.rc2606654516@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2606564731@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2606564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2606654516
X-GitHub-Login: kachick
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

Replaced in https://github.com/NixOS/nixpkgs/pull/459211/commits/1b0cd8f6308b5fb4583784ccbb8a16ebe5fb9de5
