From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-wanxiang: remove buildPhase and close to upstream
Date: Tue, 26 Aug 2025 22:15:34 +0000
Message-ID: <437189.rc2302259446@nixpkgs.nixlore.dev>
In-Reply-To: <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev> <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189#discussion_r2302259446
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -1,60 +1,35 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "amzxyz";
>      repo = "rime_wanxiang";
>      tag = "v" + finalAttrs.version;
> -    hash = "sha256-tCQ2mPOw7meA7ex7e4BgVco86MNNtxsSC9L6oaVebo4=";
> +    hash = "sha256-XVeFpDSgBRbYFKSwDszsKooMC4WJaCxEiCI2yTTCP7I=";
>    };

I guess the version bump is not related to "the fix".  If so, please place it in the second commit to make it clear.

- rime-wanxiang: fix custom patch not taking effect
- rime-wanxiang: 11.3.1 -> 11.3.2
