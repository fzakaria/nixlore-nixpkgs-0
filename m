From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone-utils: init at 0.4.3
Date: Fri, 28 Nov 2025 22:18:20 +0000
Message-ID: <466077.rc2572608218@nixpkgs.nixlore.dev>
In-Reply-To: <466077.patch.fef3e682c659@nixpkgs.nixlore.dev>
References: <466077@nixpkgs.nixlore.dev> <466077.patch.fef3e682c659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466077#discussion_r2572608218
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/partclone-utils/package.nix b/pkgs/by-name/pa/partclone-utils/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "mirror://sourceforge/partclone-utils/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-HcmLT48mz9FmdO31Ti4uOT78tLEml4ezYWyp5fltkDA=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = {
> +    license = lib.licenses.gpl2;

nit: Could a description be added? Something like (grabbed from the sourceforge website)
```
    description = "Mount images created with partclone, ntfsclone or raw (dd) images"
```
