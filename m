From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Thu, 07 May 2026 07:19:14 +0000
Message-ID: <453892.rc3199598321@nixpkgs.nixlore.dev>
In-Reply-To: <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev> <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#discussion_r3199598321
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,104 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  nodejs_24,
> +  pnpm_10,

https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm

> It is highly recommended to use a pinned version of pnpm (i.e., pnpm_9 or pnpm_10), to increase future reproducibility.
