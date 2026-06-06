From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.8.3 -> 0.9.0.2
Date: Sat, 06 Jun 2026 21:23:26 +0000
Message-ID: <515309.rc3368257051@nixpkgs.nixlore.dev>
In-Reply-To: <515309.patch.08dc6a8739ca@nixpkgs.nixlore.dev>
References: <515309@nixpkgs.nixlore.dev> <515309.patch.08dc6a8739ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515309#discussion_r3368257051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kavita/package.nix b/pkgs/by-name/ka/kavita/package.nix
> @@ -10,13 +10,13 @@
> [...]
>    pname = "kavita";
> -  version = "0.8.8.3";
> +  version = "0.9.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "kareadita";
>      repo = "kavita";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
