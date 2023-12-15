From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Fri, 15 Dec 2023 05:53:58 +0000
Message-ID: <254299.rc1427580563@nixpkgs.nixlore.dev>
In-Reply-To: <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1427580563
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  );
> +
> +  patches = [
> +    # pull missing definitions (https://github.com/Eisenwave/voxel-io/pull/3)
> +    (
> +      fetchpatch {
> +        name = "add-std-includes.patch";
> +        url = "https://web.archive.org/web/20230914180442/https://patch-diff.githubusercontent.com/raw/Eisenwave/voxel-io/pull/3.diff";

```suggestion
        url = "https://github.com/Eisenwave/voxel-io/compare/d902568de2d4afda254e533a5ee9e4ad5fe7d2be...2f800f6aca8acd0cc18f9625b411c6dc2956f2ea.patch";
```

And likewise for the other patch?

Kind of excessive going through archive.org for these just to get a permalink, isn't it?
