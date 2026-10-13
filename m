From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: Upgrade to 11, and switch to GCC NG
Date: Tue, 13 Oct 2026 19:19:58 +0000
Message-ID: <573715.rc4262999288@nixpkgs.nixlore.dev>
In-Reply-To: <573715.patch.e4d8deb59774@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev> <573715.patch.e4d8deb59774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715#discussion_r4262999288
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix b/pkgs/os-specific/bsd/netbsd/pkgs/headers.nix
> @@ -4,10 +4,11 @@
> [...]
>    sys-headers,
>    libpthread-headers,
> +  version,
>  }:
>  
>  symlinkJoin {
> -  name = "netbsd-headers-9.2";
> +  name = "netbsd-headers-${version}";

This should be in its own commit
