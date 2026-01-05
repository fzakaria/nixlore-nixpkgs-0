From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 05:04:33 +0000
Message-ID: <477027.rc2660295565@nixpkgs.nixlore.dev>
In-Reply-To: <477027.rc2660235031@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev> <477027.rc2660235031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#discussion_r2660295565
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkermit/package.nix b/pkgs/by-name/gk/gkermit/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-GfmsANeyMNCoQZKKJWdiaTY8KSWvwj5icEzeUW/Bq70=";
> +  };
> +
> +  unpackPhase = ''
> +    mkdir -p src
> +    pushd src
> +    tar xvzf $src
> +  '';

The tarball does not contain any directories (that is, it unpacks to the current directory).  Is that something `fetchzip` is OK with?
