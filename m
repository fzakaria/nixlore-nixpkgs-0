From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcp-brutal: init at 1.0.3
Date: Sun, 23 Nov 2025 23:46:17 +0000
Message-ID: <464303.rc2554417421@nixpkgs.nixlore.dev>
In-Reply-To: <464303.rc2554276960@nixpkgs.nixlore.dev>
References: <464303@nixpkgs.nixlore.dev> <464303.rc2554276960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464303#discussion_r2554417421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcp-brutal/default.nix b/pkgs/os-specific/linux/tcp-brutal/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  kernel,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "tcp-brutal-${finalAttrs.version}-${kernel.version}";
> +  version = "1.0.3";

Solved
