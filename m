From: "dwisiswant0" <dwisiswant0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mubeng: 0.22.0 -> 0.23.0
Date: Fri, 08 Aug 2025 00:40:04 +0000
Message-ID: <430543.rc2261707400@nixpkgs.nixlore.dev>
In-Reply-To: <430543.patch.84afbb9bf217@nixpkgs.nixlore.dev>
References: <430543@nixpkgs.nixlore.dev> <430543.patch.84afbb9bf217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430543#discussion_r2261707400
X-GitHub-Login: dwisiswant0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mubeng/package.nix b/pkgs/by-name/mu/mubeng/package.nix
> @@ -6,16 +6,16 @@
>  
>  buildGoModule rec {
>    pname = "mubeng";
> -  version = "0.22.0";
> +  version = "0.23.0";
>  
>    src = fetchFromGitHub {
>      owner = "kitabisa";

```suggestion
    owner = "mubeng";
```
