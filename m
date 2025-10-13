From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Mon, 13 Oct 2025 18:06:14 +0000
Message-ID: <435928.rc2427003351@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2427003351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-idl/package.nix b/pkgs/by-name/ta/tango-idl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    hash = "sha256-etXjey4X5mNCHLtu3TyQv0S9uP4BSfZVNN8YDc/fp68=";
> +  };
> +
> +  postPatch = ''
> +    # https://github.com/NixOS/nixpkgs/issues/144170
> +    substituteInPlace cmake/tangoidl.pc.cmake \
> +        --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@

same as above
