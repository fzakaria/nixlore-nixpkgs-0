From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gladtex: unstable-2023-01-22->4.0
Date: Tue, 28 Jul 2026 09:25:52 +0000
Message-ID: <546510.rc3664353896@nixpkgs.nixlore.dev>
In-Reply-To: <546510.patch.0e536da5e15d@nixpkgs.nixlore.dev>
References: <546510@nixpkgs.nixlore.dev> <546510.patch.0e536da5e15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546510#discussion_r3664353896
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gladtex/package.nix b/pkgs/by-name/gl/gladtex/package.nix
> @@ -4,16 +4,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "humenda";
>      repo = "GladTeX";
> -    rev = "f84e63836622ff1325dfddc7c5649f11a795afa0";
> -    sha256 = "sha256-B5sNEmLO4iIJRDgcPhr9LFKV77dPJws8ITNz4R+FE08=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-z8DZxQRLibEHdMAR8S4Gz1rwBqXXwkd25scUNbBHs2g=";

```suggestion
    hash = "sha256-z8DZxQRLibEHdMAR8S4Gz1rwBqXXwkd25scUNbBHs2g=";
```
