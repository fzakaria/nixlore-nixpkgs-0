From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Mon, 27 Jul 2026 20:35:25 +0000
Message-ID: <515744.rc3660714419@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3651904203@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3651904203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3660714419
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  patches = [ ./use-writable-runtime-paths.patch ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/comfyui $out/bin
> +    cp -r . $out/share/comfyui

This seems IMO like a nitpick to me, because you are asking/seeking a personal change that not necessarily blocks this pr from merging. I want to make you aware when reviewing [nitpicks are discouraged in nixpkgs](https://github.com/NixOS/nixpkgs?tab=contributing-ov-file#a-reviewer-requested-a-bunch-of-insubstantial-changes). So we shouldn't block this pr because of this review comment.
