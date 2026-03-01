From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 05:04:24 +0000
Message-ID: <495398.rc2868431426@nixpkgs.nixlore.dev>
In-Reply-To: <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev> <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#discussion_r2868431426
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    -I${curl.dev}/include
> +  '';
> +
> +  installFlags = [ "PREFIX=${placeholder "out"}/" ];
> +
> +  meta = {
> +    description = "Psychology Experiment Building Language";
> +    license = lib.licenses.gpl2;

https://github.com/stmueller/pebl/blob/20e355d117e3a699b60008a1ba9d2c57e1b72f92/src/base/Pebl.l#L13-L16

```suggestion
    license = lib.licenses.gpl2Plus;
```

This repo also seem to contain files with GPL3 and other licenses.  You may need to add all of them to this list.
