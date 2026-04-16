From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fmt_11: remove version
Date: Thu, 16 Apr 2026 23:08:21 +0000
Message-ID: <510690.rc3096890911@nixpkgs.nixlore.dev>
In-Reply-To: <510690.patch.817748f1f0e9@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev> <510690.patch.817748f1f0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690#discussion_r3096890911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
> @@ -2,32 +2,41 @@
> [...]
>    toml11 = fetchFromGitHub rec {
>      owner = "ToruNiina";
>      repo = "toml11";
> -    version = "4.2.0";
> +    version = "4.4.0";
>      tag = "v${version}";
> -    sha256 = "sha256-NUuEgTpq86rDcsQnpG0IsSmgLT0cXhd1y32gT57QPAw=";
> +    sha256 = "sha256-sgWKYxNT22nw376ttGsTdg0AMzOwp8QH3E8mx0BZJTQ=";

```suggestion
    hash = "sha256-sgWKYxNT22nw376ttGsTdg0AMzOwp8QH3E8mx0BZJTQ=";
```
