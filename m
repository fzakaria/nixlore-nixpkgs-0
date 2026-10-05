From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.24.0 -> 0.26.0
Date: Mon, 05 Oct 2026 22:02:35 +0000
Message-ID: <570513.rc4189308640@nixpkgs.nixlore.dev>
In-Reply-To: <570513.rc4187445184@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev> <570513.rc4187445184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513#discussion_r4189308640
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -209,8 +209,18 @@ let
>    triton-kernels = fetchFromGitHub {
>      owner = "triton-lang";
>      repo = "triton";
> -    tag = "v3.6.0";
> -    hash = "sha256-JFSpQn+WsNnh7CAPlcpOcUp0nyKXNbJEANdXqmkt4Tc=";
> +    tag = "v3.5.1";

Hi,

Just because it's pinned to 3.5.1 in vLLM.
I think I can revert it to 3.6.0.

Best Regards
