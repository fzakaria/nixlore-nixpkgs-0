From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 17:46:49 +0000
Message-ID: <550244.rc3741236184@nixpkgs.nixlore.dev>
In-Reply-To: <550244.r4889151916@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.r4889151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741236184
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  autoPatchelfHook,
> +  bash,
> +  cairo,
> +  fd,
> +  git,
> +  gnutar,
> +  makeWrapper,
> +  nodejs_26,

Any reason for going with `nodejs_26` instead of `nodejs` (which would be v24)?

Looking at its requirements, it should be fine: [PrimeIntellect-ai/prime-agent@`v0.7.0`/package.json#L49](https://github.com/PrimeIntellect-ai/prime-agent/blob/v0.7.0/package.json#L49)
