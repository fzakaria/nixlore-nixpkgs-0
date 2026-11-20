From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mesh-llm: init module
Date: Fri, 20 Nov 2026 03:01:44 +0000
Message-ID: <581183.rc4637971614@nixpkgs.nixlore.dev>
In-Reply-To: <581183.patch.f8d19a39cc1c@nixpkgs.nixlore.dev>
References: <581183@nixpkgs.nixlore.dev> <581183.patch.f8d19a39cc1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581183#discussion_r4637971614
X-GitHub-Login: ConnorBaker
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

Maybe worth linking to the cuda docs so people know how to configure it for their capability?
