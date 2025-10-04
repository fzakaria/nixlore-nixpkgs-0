From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsvg: 0.9.3 -> 0.10.0
Date: Sat, 04 Oct 2025 20:26:02 +0000
Message-ID: <448609.rc2404157886@nixpkgs.nixlore.dev>
In-Reply-To: <448609.patch.dfe2466ce3c0@nixpkgs.nixlore.dev>
References: <448609@nixpkgs.nixlore.dev> <448609.patch.dfe2466ce3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448609#discussion_r2404157886
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termsvg/package.nix b/pkgs/by-name/te/termsvg/package.nix
> @@ -6,13 +6,13 @@
>  
>  buildGoModule rec {
>    pname = "termsvg";
> -  version = "0.9.3";
> +  version = "0.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "mrmarble";

We could capitalize the repo owners name.
```suggestion
    owner = "MrMarble";
```

This would also apply to `meta.homepage`.
