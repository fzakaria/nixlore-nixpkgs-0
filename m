From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-nova: fix version, use finalAttrs
Date: Wed, 29 Jul 2026 06:56:03 +0000
Message-ID: <546502.rc3671733166@nixpkgs.nixlore.dev>
In-Reply-To: <546502.patch.fd9c13076180@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev> <546502.patch.fd9c13076180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502#discussion_r3671733166
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
> @@ -5,14 +5,14 @@
> [...]
> +  version = "6.0";
>  
>    src = fetchFromGitHub {
>      owner = "EliverLara";
>      repo = "Sweet";
> -    rev = "6e82150d7c3bb1e30ed9bd64de4d2ddd8e113205";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-vy4SO1j4y/cUmbQJNqW1/EPJljEtaRrigYIg4yMKXr4=";

Hash is supposed to change, can you verify?
