From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-aitum-multistream: 1.0.7 -> 1.0.10
Date: Wed, 02 Dec 2026 22:29:29 +0000
Message-ID: <596554.rc4777021942@nixpkgs.nixlore.dev>
In-Reply-To: <596554.patch.d6be43ac4664@nixpkgs.nixlore.dev>
References: <596554@nixpkgs.nixlore.dev> <596554.patch.d6be43ac4664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596554#discussion_r4777021942
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
> @@ -6,22 +6,23 @@
> [...]
> +    hash = "sha256-XCJNjfHn2q1GSFi/7ENwuNvwvRPNh0lU2O2v2fbuiDs=";
>    };
>  
> -  # Remove after https://github.com/Aitum/obs-aitum-multistream/pull/15 is released :)
> -  patches = [ ./obs-aitum-multistream.diff ];
> -
>    # Fix FTBFS with Qt >= 6.8
>    prePatch = ''

prePatch can go too.
