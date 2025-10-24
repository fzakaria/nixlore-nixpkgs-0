From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.6 -> 2.5.7
Date: Fri, 24 Oct 2025 13:03:15 +0000
Message-ID: <455217.rc2460360441@nixpkgs.nixlore.dev>
In-Reply-To: <455217.patch.514f43f77c26@nixpkgs.nixlore.dev>
References: <455217@nixpkgs.nixlore.dev> <455217.patch.514f43f77c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455217#discussion_r2460360441
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -24,13 +24,13 @@
> [...]
>    pname = "onedrive";
> -  version = "2.5.6";
> +  version = "2.5.7";
>  
>    src = fetchFromGitHub {
>      owner = "abraunegg";
>      repo = "onedrive";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
