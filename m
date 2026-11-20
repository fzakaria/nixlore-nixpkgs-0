From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mesh-llm: init module
Date: Fri, 20 Nov 2026 10:30:33 +0000
Message-ID: <581183.rc4641343341@nixpkgs.nixlore.dev>
In-Reply-To: <581183.rc4637971614@nixpkgs.nixlore.dev>
References: <581183@nixpkgs.nixlore.dev> <581183.rc4637971614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581183#discussion_r4641343341
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mesh-llm.md b/nixos/modules/services/misc/mesh-llm.md
> @@ -0,0 +1,157 @@
> [...]
> +
> +Enable a GPU backend with the nixpkgs settings, for example CUDA:
> +
> +```nix
> +{
> +  nixpkgs.config = {
> +    allowUnfree = true;
> +    cudaSupport = true;

Added, it now links to the "Configuring Nixpkgs for CUDA" section in the Nixpkgs manual for cudaCapabilities
