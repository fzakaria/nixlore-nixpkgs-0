From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.29 -> 0.0.31
Date: Wed, 10 Jun 2026 00:38:32 +0000
Message-ID: <524309.rc3384712378@nixpkgs.nixlore.dev>
In-Reply-To: <524309.patch.851cbf9e1e9a@nixpkgs.nixlore.dev>
References: <524309@nixpkgs.nixlore.dev> <524309.patch.851cbf9e1e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524309#discussion_r3384712378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
> @@ -3,24 +3,24 @@
> [...]
>    pname = "rmfakecloud";
> -  version = "0.0.29";
> +  version = "0.0.31";
>  
>    src = fetchFromGitHub {
>      owner = "ddvk";
>      repo = "rmfakecloud";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
