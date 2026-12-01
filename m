From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Tue, 01 Dec 2026 18:29:28 +0000
Message-ID: <574321.rc4758957989@nixpkgs.nixlore.dev>
In-Reply-To: <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4758957989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    #endif
> +    EOF
> +  '';
> +
> +  # Runs autoreconf and generates po/POTFILES.in.
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

Can we use autoreconfHook instead? then also nativeBuildInputs can be cleaned up.
