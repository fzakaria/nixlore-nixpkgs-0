From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.36 -> 0.7.37
Date: Sun, 24 May 2026 14:12:10 +0000
Message-ID: <522674.rc3294782473@nixpkgs.nixlore.dev>
In-Reply-To: <522674.patch.82679a6d3f3c@nixpkgs.nixlore.dev>
References: <522674@nixpkgs.nixlore.dev> <522674.patch.82679a6d3f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522674#discussion_r3294782473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsolv/package.nix b/pkgs/by-name/li/libsolv/package.nix
> @@ -18,16 +19,24 @@
> [...]
> -  version = "0.7.36";
> +  version = "0.7.37";
>    pname = "libsolv";
>  
>    src = fetchFromGitHub {
>      owner = "openSUSE";
>      repo = "libsolv";
>      rev = finalAttrs.version;

nit

```suggestion
    tag = finalAttrs.version;
```
