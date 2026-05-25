From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Mon, 25 May 2026 15:07:53 +0000
Message-ID: <453557.rc3298847821@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3295218283@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3295218283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3298847821
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  docbook-xsl-ns,
> +  libxslt,
> +  nixosTests,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "account-utils";
> +  version = "1.2.0-unstable-05-13-2026"; # some fixes to trivial oversights right after 1.2.0

I asked upstream, but fixed the date format in the meantime
