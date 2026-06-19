From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terminal-notifier: replace binary fetch with build
Date: Fri, 19 Jun 2026 11:55:15 +0000
Message-ID: <529756.rc3442297165@nixpkgs.nixlore.dev>
In-Reply-To: <529756.patch.c192e48eb8df@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev> <529756.patch.c192e48eb8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756#discussion_r3442297165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
> @@ -2,26 +2,32 @@
> [...]
> -  fetchzip,
> +  fetchFromGitHub,
> +  ibtool,
> +  xcbuildHook,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "terminal-notifier";

```suggestion
```
nit
