From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:20:43 +0000
Message-ID: <435928.rc2318794535@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318794535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-idl/package.nix b/pkgs/by-name/ta/tango-idl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +        --replace-warn '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
> +  '';
> +
> +  meta = {
> +    description = "Tango CORBA IDL file";
> +    homepage = "https://gitlab.com/tango-controls/tango-idl";
> +    license = lib.licenses.lgpl3;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
You are sure all all platforms are supported?
