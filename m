From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-proxy: init at 0.1.4
Date: Tue, 26 May 2026 12:20:50 +0000
Message-ID: <520318.rc3303582893@nixpkgs.nixlore.dev>
In-Reply-To: <520318.rc3302204849@nixpkgs.nixlore.dev>
References: <520318@nixpkgs.nixlore.dev> <520318.rc3302204849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520318#discussion_r3303582893
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-proxy/package.nix b/pkgs/by-name/wl/wl-proxy/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      installShellCompletion --cmd ${b} \
> +        --bash <($out/bin/${b} --generate-completion bash) \
> +        --zsh <($out/bin/${b} --generate-completion zsh) \
> +        --fish <($out/bin/${b} --generate-completion fish)
> +    '') bins
> +  );
> +
> +  doCheck = false;

> Please make the tests pass.

Done.

Previously I thought the test requires a running Wayland session so I just disable it. Turned out I was wrong.
