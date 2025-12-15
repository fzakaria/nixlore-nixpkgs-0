From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 4.2.4 -> 4.3.2
Date: Mon, 15 Dec 2025 15:45:10 +0000
Message-ID: <465304.rc2619948020@nixpkgs.nixlore.dev>
In-Reply-To: <465304.patch.d882a66eccb5@nixpkgs.nixlore.dev>
References: <465304@nixpkgs.nixlore.dev> <465304.patch.d882a66eccb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465304#discussion_r2619948020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bstring/package.nix b/pkgs/by-name/bs/bstring/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-efXMSRcPgo+WlOdbS1kY2PYQqSVwcsVSyU1JfsU8OOo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config

It seems like we don't have libraries to be found, so pkg-config can probably be omited.
