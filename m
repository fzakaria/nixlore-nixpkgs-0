From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acltoolkit: update to use python3Packages and enable pyproject support
Date: Thu, 05 Feb 2026 23:21:52 +0000
Message-ID: <487310.rc2771563602@nixpkgs.nixlore.dev>
In-Reply-To: <487310.patch.10c05ee10494@nixpkgs.nixlore.dev>
References: <487310@nixpkgs.nixlore.dev> <487310.patch.10c05ee10494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487310#discussion_r2771563602
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
> @@ -1,13 +1,13 @@
> [...]
> +  python3Packages,
>    fetchFromGitHub,
>  }:
>  
> -python3.pkgs.buildPythonPackage {
> +python3Packages.buildPythonPackage {
>    pname = "acltoolkit";
>    version = "0-unstable-2023-02-03";

Another modernization:

```suggestion
  version = "0.2.2-unstable-2023-02-03";
```
