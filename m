From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurrican: init at 1.0.9.3-unstable-2026-04-05
Date: Sat, 30 May 2026 08:49:11 +0000
Message-ID: <520711.rc3328478013@nixpkgs.nixlore.dev>
In-Reply-To: <520711.patch.caccf893ad8f@nixpkgs.nixlore.dev>
References: <520711@nixpkgs.nixlore.dev> <520711.patch.caccf893ad8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520711#discussion_r3328478013
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurrican/package.nix b/pkgs/by-name/hu/hurrican/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  finalAttrs:
> +  let
> +    root = "${finalAttrs.src}/Hurrican";
> +    iconName = "hurrican";
> +  in
> +  {
> +    pname = "hurrican";
> +    version = "0-unstable-2026-04-05";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

So if I understand this correctly it should be:
```suggestion
    version = "1.0.9.3-unstable-2026-04-05";
```
