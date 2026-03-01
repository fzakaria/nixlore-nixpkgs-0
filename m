From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Sun, 01 Mar 2026 23:34:29 +0000
Message-ID: <487987.rc2869992489@nixpkgs.nixlore.dev>
In-Reply-To: <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev> <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#discussion_r2869992489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -70,11 +74,13 @@
> [...]
>    tiktoken,
> +  timm,
>    tokenizers,
>    torch,
>    torchaudio,
>    torchvision,
>    transformers,
> +  triton-kernels,

```suggestion
```

This name doesn't exist in nixpkgs, but instead is a src that is fetched further down.
