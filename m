From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greptimedb: 1.2.1 -> 1.3.1
Date: Thu, 26 Nov 2026 03:03:29 +0000
Message-ID: <593379.rc4703423878@nixpkgs.nixlore.dev>
In-Reply-To: <593379.patch.bd4c886c12c1@nixpkgs.nixlore.dev>
References: <593379@nixpkgs.nixlore.dev> <593379.patch.bd4c886c12c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593379#discussion_r4703423878
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
> @@ -16,33 +17,78 @@
> [...]
> -    hash = "sha256-hE4hQ3NR0UPVghQv84jdpV+xeWpapxWfBR3PSTFHhww=";
> +    hash = "sha256-cMQOqtNiCxbr44lf4zELR6qEBOPm1mCrgaQqarSCCP8=";
>    };
>  
> -  cargoHash = "sha256-xkirWIE+RoZVDzkpGk4gf1DHybqCmGO6EzlVnbz+0A8=";
> +  cargoHash = "sha256-qtvPTEWWdCn2WnDZZQQv2FMmySH0pPXWpTBjak1JPQI=";
> +
> +  substraitGenVersion = writeText "substrait-version.in" ''

Will this text need to be updated if greptimedb is updated?
