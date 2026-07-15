From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust-benchmark-tools: init
Date: Wed, 15 Jul 2026 20:32:01 +0000
Message-ID: <541934.rc3590553123@nixpkgs.nixlore.dev>
In-Reply-To: <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
References: <541934@nixpkgs.nixlore.dev> <541934.patch.ac61dddf2ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541934#discussion_r3590553123
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust-benchmark-tools/package.nix b/pkgs/by-name/fa/faust-benchmark-tools/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +      This package intentionally excludes the JACK/GTK runners (dynamic-jack-gtk,
> +      faust-osc-controller, signal-tester, box-tester) and the WASM bench
> +      tools to keep the closure small. They can be packaged separately if
> +      needed.
> +    '';
> +    homepage = "https://github.com/grame-cncm/faust/tree/master-dev/tools/benchmark";
> +    changelog = "https://github.com/grame-cncm/faust/blob/${finalAttrs.version}/Changes.txt";
> +    license = lib.licenses.gpl2;

One nit: use gpl2Only or gpl2Plus depending on the actual license chosen by upstream, gpl2 is deprecated.
