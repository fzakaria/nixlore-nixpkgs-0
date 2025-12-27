From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 27 Dec 2025 00:48:59 +0000
Message-ID: <472797.rc2648785087@nixpkgs.nixlore.dev>
In-Reply-To: <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2648785087
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule {
>    pname = "mop";
> -  version = "1.0.0";
> +  version = "unstable-2025-12-20";

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "0-unstable-2025-12-20";
```
