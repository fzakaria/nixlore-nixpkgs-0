From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: 1.0.64 -> 1.0.73
Date: Sat, 03 Jan 2026 07:59:10 +0000
Message-ID: <470607.rc2658789534@nixpkgs.nixlore.dev>
In-Reply-To: <470607.rc2637430386@nixpkgs.nixlore.dev>
References: <470607@nixpkgs.nixlore.dev> <470607.rc2637430386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470607#discussion_r2658789534
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
> @@ -4,38 +4,39 @@
>    fetchFromGitHub,
>    lib,
>    makeBinaryWrapper,
> -  nodejs_24,
> -  pnpm_9,
> +  nodejs_20,

IMO it is also reasonable to lock the upstream version, it will at least help us reduce some unnecessary potential issues.
