From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.24.0 -> 0.26.0
Date: Tue, 06 Oct 2026 07:47:18 +0000
Message-ID: <570513.rc4192797373@nixpkgs.nixlore.dev>
In-Reply-To: <570513.rc4192746644@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev> <570513.rc4192746644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513#discussion_r4192797373
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -388,14 +393,16 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
>  
>    patches = [
>      ./0002-setup.py-nix-support-respect-cmakeFlags.patch
>      ./0003-propagate-pythonpath.patch
>      ./0005-drop-intel-reqs.patch
>      ./0006-drop-rocm-extra-reqs.patch
> +    ./0007-laguna-rope-per-layer.patch
> +    ./0008-cpu-moe-sigmoid.patch

Hi,

I haven't submitted the PR for this fix yet.
It's to fix the launch of Laguna XS.

Best Regards
