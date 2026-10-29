From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] visidata: 3.4 -> 3.5, fix tests, build man pages
Date: Thu, 29 Oct 2026 10:57:27 +0000
Message-ID: <580408.rc4411483121@nixpkgs.nixlore.dev>
In-Reply-To: <580408.patch.2f1c0c9b76e2@nixpkgs.nixlore.dev>
References: <580408@nixpkgs.nixlore.dev> <580408.patch.2f1c0c9b76e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580408#discussion_r4411483121
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
> @@ -3,33 +3,48 @@
> [...]
> +    patchShebangs dev/mkman.sh visidata/man/parse_options.py
> +  '';
> +
>    build-system = with python3Packages; [
>      setuptools
>    ];
>  
> +  # setup.py runs dev/mkman.sh and silently ships no man pages if it fails

```suggestion
```
