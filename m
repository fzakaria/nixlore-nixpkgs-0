From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file-rename: 0.20 -> 2.02
Date: Mon, 09 Nov 2026 20:39:43 +0000
Message-ID: <557035.rc4517717227@nixpkgs.nixlore.dev>
In-Reply-To: <557035.patch.25320683f4f5@nixpkgs.nixlore.dev>
References: <557035@nixpkgs.nixlore.dev> <557035.patch.25320683f4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557035#discussion_r4517717227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/file-rename/package.nix b/pkgs/by-name/fi/file-rename/package.nix
> @@ -1,33 +1,18 @@
> [...]
>    pname = "File-Rename";
> -  version = "0.20";
> +  version = "2.02";
>  
>    src = fetchurl {
> -    url = "mirror://cpan/authors/id/R/RM/RMBARKER/File-Rename-0.20.tar.gz";
> -    sha256 = "1cf6xx2hiy1xalp35fh8g73j67r0w0g66jpcbc6971x9jbm7bvjy";
> +    url = "mirror://cpan/authors/id/R/RM/RMBARKER/File-Rename-2.02.tar.gz";

```suggestion
    url = "mirror://cpan/authors/id/R/RM/RMBARKER/File-Rename-${version}.tar.gz";
```
