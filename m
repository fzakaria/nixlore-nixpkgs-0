From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Mon, 04 May 2026 11:30:32 +0000
Message-ID: <510895.rc3181196638@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3180835239@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3180835239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3181196638
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/daed.nix b/nixos/tests/daed.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  name = "dae";
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ ccicnce113424 ];
> +  };
> +
> +  nodes.machine =

This is an eBPF-based proxy tool. Since containers share the host's kernel, this tool is not suitable for containers.
