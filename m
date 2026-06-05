From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 16:18:03 +0000
Message-ID: <528484.rc3363924091@nixpkgs.nixlore.dev>
In-Reply-To: <528484.rc3363887529@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.rc3363887529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3363924091
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -143,54 +104,72 @@ stdenv.mkDerivation (
> [...]
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        pnpmWorkspaces
> +        ;
> +
> +      fetcherVersion = 3;

The Nixpkgs Reference Manual states that new packages should use version 3. Version 4 is not even documented there. https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm-fetcherVersion

Is this a lack of documentation in the manual?
