From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Wed, 22 Apr 2026 14:53:23 +0000
Message-ID: <512018.rc3124850553@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3123772311@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3123772311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3124850553
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -1,17 +1,37 @@
> [...]
> +    "Arg",
> +    "Args",
> +    "EnvValue",
> +    "Remote",
> +    "_Env",
> +    "cleanup_ssh",
> +    "run_wrapper",
> +]

Done.
