From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdup: 1.1.15 -> 1.1.16-unstable-2024-03-05
Date: Fri, 26 Jun 2026 07:18:21 +0000
Message-ID: <534126.rc3479780806@nixpkgs.nixlore.dev>
In-Reply-To: <534126.patch.3d3d66646cb2@nixpkgs.nixlore.dev>
References: <534126@nixpkgs.nixlore.dev> <534126.patch.3d3d66646cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534126#discussion_r3479780806
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdup/package.nix b/pkgs/by-name/rd/rdup/package.nix
> @@ -5,29 +5,38 @@
> [...]
> +  pcre2,
> +  coreutils,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "rdup";
> -  version = "1.1.15";
> +  version = "1.1.16-unstable-2024-03-05";

```suggestion
  version = "1.1.15-unstable-2024-03-05";
```

I think it should be still 1.1.15, unless im misunderstanding https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
