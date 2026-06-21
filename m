From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunbun: 1.5.0 -> 1.6.1
Date: Sun, 21 Jun 2026 14:35:47 +0000
Message-ID: <533737.rc3448579252@nixpkgs.nixlore.dev>
In-Reply-To: <533737.patch.0641f5a26e22@nixpkgs.nixlore.dev>
References: <533737@nixpkgs.nixlore.dev> <533737.patch.0641f5a26e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533737#discussion_r3448579252
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bunbun/package.nix b/pkgs/by-name/bu/bunbun/package.nix
> @@ -8,16 +8,17 @@
> [...]
> +  version = "1.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "devraza";
>      repo = "bunbun";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-3f/G0Vx1uXeH3QMDVUAHWi4Pf/B88/4F+4XywVsp3/4=";
> +    # There is no 1.6.1 tag on github. This corresponds to the commit of the release.

Can you file an issue upstream please?
