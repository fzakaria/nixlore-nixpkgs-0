From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topydo: 0.14 -> 0.16
Date: Mon, 04 May 2026 15:12:39 +0000
Message-ID: <515739.rc3182544137@nixpkgs.nixlore.dev>
In-Reply-To: <515739.patch.867436bd52b5@nixpkgs.nixlore.dev>
References: <515739@nixpkgs.nixlore.dev> <515739.patch.867436bd52b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515739#discussion_r3182544137
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topydo/package.nix b/pkgs/by-name/to/topydo/package.nix
> @@ -2,31 +2,21 @@
> [...]
> -  version = "0.14";
> +  version = "0.16";
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "topydo";
>      repo = "topydo";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
