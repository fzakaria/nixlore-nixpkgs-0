From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.8.4 -> 2.9.2
Date: Wed, 24 Sep 2025 18:16:53 +0000
Message-ID: <436159.rc2376679328@nixpkgs.nixlore.dev>
In-Reply-To: <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev> <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159#discussion_r2376679328
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
> @@ -30,13 +31,13 @@
> [...]
>    pname = "pdal";
> -  version = "2.8.4";
> +  version = "2.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "PDAL";
>      repo = "PDAL";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
