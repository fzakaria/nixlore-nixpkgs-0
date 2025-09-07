From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypnotix: 5.2 -> 5.3
Date: Sun, 07 Sep 2025 04:04:18 +0000
Message-ID: <440797.rc2328482272@nixpkgs.nixlore.dev>
In-Reply-To: <440797.patch.4b2f653da881@nixpkgs.nixlore.dev>
References: <440797@nixpkgs.nixlore.dev> <440797.patch.4b2f653da881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440797#discussion_r2328482272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
> @@ -15,13 +15,13 @@
> [...]
>    pname = "hypnotix";
> -  version = "5.2";
> +  version = "5.3";
>  
>    src = fetchFromGitHub {
>      owner = "linuxmint";
>      repo = "hypnotix";
>      rev = version;

```suggestion
    tag = version;
```
and use `src.tag` in the changelog
