From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gettext: Split into multiple packages
Date: Mon, 28 Sep 2026 15:38:58 +0000
Message-ID: <567488.rc4124104949@nixpkgs.nixlore.dev>
In-Reply-To: <567488.rc4123203274@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev> <567488.rc4123203274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488#discussion_r4124104949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -899,6 +899,11 @@ with pkgs;
>      makeWrapper = makeBinaryWrapper;
>    };
>  
> +  roleHook = makeSetupHook {
> +    name = "role-hook";
> +    meta.license = lib.licenses.mit;
> +  } ../build-support/setup-hooks/role.bash;

This file already exists in Nixpkgs. This just assigns it an attribute so it can be used in by-name.
