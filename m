From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 12:45:37 +0000
Message-ID: <580925.rc4423742857@nixpkgs.nixlore.dev>
In-Reply-To: <580925.rc4423565700@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev> <580925.rc4423565700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#discussion_r4423742857
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  # Tests depend on host process state and paths outside the build sandbox.
> +  doCheck = false;
> +
> +  postInstall = ''
> +    ln -s herdr-core $out/bin/hc
> +    install -Dm644 LICENSE -t $out/share/licenses/herdr-core

See above :)
