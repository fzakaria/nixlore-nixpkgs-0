From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfsam-basic: 5.4.1 -> 6.0.5
Date: Sun, 23 Aug 2026 19:15:22 +0000
Message-ID: <555790.rc3839362340@nixpkgs.nixlore.dev>
In-Reply-To: <555790.patch.717d8ec73497@nixpkgs.nixlore.dev>
References: <555790@nixpkgs.nixlore.dev> <555790.patch.717d8ec73497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555790#discussion_r3839362340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
> @@ -18,23 +23,134 @@
> [...]
>    pname = "pdfsam-basic";
> -  version = "5.4.1";
> +  version = "6.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "torakiki";
>      repo = "pdfsam";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
nit
