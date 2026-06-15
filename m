From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.liger-kernel: init at 0.8.0
Date: Mon, 15 Jun 2026 13:49:42 +0000
Message-ID: <531922.rc3413961874@nixpkgs.nixlore.dev>
In-Reply-To: <531922.patch.a2808548304e@nixpkgs.nixlore.dev>
References: <531922@nixpkgs.nixlore.dev> <531922.patch.a2808548304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531922#discussion_r3413961874
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "liger_kernel" ];
> +
> +  meta = {
> +    description = "Efficient Triton Kernels for LLM Training";
> +    homepage = "hhttps://github.com/linkedin/liger-kernel";
> +    changelog = "https://github.com/linkedin/liger-kernel/releases/tag/v${version}";


```suggestion
    changelog = "https://github.com/linkedin/liger-kernel/releases/tag/${finalAttrs.src.tag}";
```
