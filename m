From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Fri, 24 Jul 2026 09:05:02 +0000
Message-ID: <521006.rc3644245690@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3638701774@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3638701774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3644245690
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,68 +9,94 @@
> [...]
> -        netifaces
> -        dbus-python
> -        rich
> -      ]
> -    ))
>      libuuid
>      bash-completion
> +    iproute2

You then need to add this also to the PATH variable when wrapping the Python binary. It won't automatically be available otherwise.
