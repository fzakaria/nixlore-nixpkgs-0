From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Wed, 26 Nov 2025 09:11:22 +0000
Message-ID: <463370.rc2564135221@nixpkgs.nixlore.dev>
In-Reply-To: <463370.rc2563947673@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.rc2563947673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2564135221
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    fcft
> +    wayland-scanner
> +  ];
> +  makeFlags = [
> +    # The PREFIX var is hardcoded in the makefile.
> +    "PREFIX=$(out)"
> +  ];
> +  meta = with lib; {

Fantastic. For clarification, even more frequently, I will see `with lib.maintainers;`, `with maintainers;` or `with lib;` on the maintainers property.
This and all other uses of `with` in `meta` is included, right?
