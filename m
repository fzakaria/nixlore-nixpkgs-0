From: "Dvd-Znf" <Dvd-Znf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: 1.1.16 -> 1.1.19
Date: Wed, 04 Feb 2026 12:20:36 +0000
Message-ID: <477215.rc2763734367@nixpkgs.nixlore.dev>
In-Reply-To: <477215.patch.0e930f4628f1@nixpkgs.nixlore.dev>
References: <477215@nixpkgs.nixlore.dev> <477215.patch.0e930f4628f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477215#discussion_r2763734367
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
> @@ -18,14 +18,14 @@
>  # instead of adding this to `services.udev.packages` on NixOS,
>  python3Packages.buildPythonApplication rec {
>    pname = "solaar";
> -  version = "1.1.16";
> +  version = "1.1.18";

version 1.1.19 got released in the meantime
- #486880

```suggestion
  version = "1.1.19";
```
