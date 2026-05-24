From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 19:54:12 +0000
Message-ID: <453557.rc3295218283@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295218283
X-GitHub-Login: emilazy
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

The date format should be `-unstable-2026-05-13`. But maybe we could ask upstream for a 1.2.1?
