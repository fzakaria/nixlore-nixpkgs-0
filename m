From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faac: 1.31.1 -> 1.50
Date: Wed, 27 May 2026 15:13:54 +0000
Message-ID: <524576.rc3311786449@nixpkgs.nixlore.dev>
In-Reply-To: <524576.patch.9e03c05be69d@nixpkgs.nixlore.dev>
References: <524576@nixpkgs.nixlore.dev> <524576.patch.9e03c05be69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524576#discussion_r3311786449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
> @@ -2,33 +2,36 @@
> [...]
>      tag = "faac-${finalAttrs.version}";
> -    hash = "sha256-mSdFnmOOpCJ9lvX1vLyAZdK7m+0cUSdLTScGs+Sh1Rc=";
> +    hash = "sha256-264+OHyqG5Ccwx15cHhDqsk+9Z6UsdYr0bvrPWHP5xw=";
>    };
>  
> -  configureFlags = lib.optional mp4v2Support "--with-external-mp4v2";
> -
>    hardeningDisable = [ "format" ];

Can we remove this now, too?
