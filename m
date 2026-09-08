From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: init at 0.22.3
Date: Tue, 08 Sep 2026 14:06:23 +0000
Message-ID: <559701.rc3958743952@nixpkgs.nixlore.dev>
In-Reply-To: <559701.rc3953223928@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev> <559701.rc3953223928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701#discussion_r3958743952
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "GitButler CLI for virtual branches and stacked diffs";
> +    homepage = "https://gitbutler.com";
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${finalAttrs.version}";
> +    license = lib.licenses.fsl11Mit;

I missed that, thanks for clarifying.
