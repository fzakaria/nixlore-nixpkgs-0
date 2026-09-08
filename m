From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: init at 0.22.3
Date: Tue, 08 Sep 2026 12:21:20 +0000
Message-ID: <559701.rc3957826729@nixpkgs.nixlore.dev>
In-Reply-To: <559701.rc3953223928@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev> <559701.rc3953223928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701#discussion_r3957826729
X-GitHub-Login: Parry-97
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

I've read the source and for what I understand The FSL's MIT conversion is per-version, not per-project. the license defines the Software as "each version of the software that we make available". I think it would only apply to older releases of this package. Since this is crate of the overall Gitbutler workspace, i've matched it to the existing gitbutler package, which also uses FSL-1.1-MIT.
