From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.unsloth: 2025.9.4 -> 2026.2.1
Date: Wed, 18 Mar 2026 16:49:59 +0000
Message-ID: <495958.rc2954850080@nixpkgs.nixlore.dev>
In-Reply-To: <495958.rc2954835142@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev> <495958.rc2954835142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958#discussion_r2954850080
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch b/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
> @@ -1,29 +1,20 @@
> [...]
> + del delete_key, major_torch, minor_torch, torch_version, importlib_version, find_spec
>   
>  -if not ("UNSLOTH_IS_PRESENT" in os.environ):
>  -    raise ImportError("Please install Unsloth via `pip install unsloth`!")
> - pass
>   
>   try:
> +     print("🦥 Unsloth: Will patch your computer to enable 2x faster free finetuning.")

https://github.com/unslothai/unsloth-zoo/blob/main/unsloth_zoo/__init__.py#L281-L284
