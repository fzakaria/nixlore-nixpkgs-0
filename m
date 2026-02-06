From: "janezpodhostnik" <janezpodhostnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skywalking-eyes: init at 0.8.0
Date: Fri, 06 Feb 2026 17:57:10 +0000
Message-ID: <486953.rc2775364091@nixpkgs.nixlore.dev>
In-Reply-To: <486953.rc2774691740@nixpkgs.nixlore.dev>
References: <486953@nixpkgs.nixlore.dev> <486953.rc2774691740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486953#discussion_r2775364091
X-GitHub-Login: janezpodhostnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skywalking-eyes/package.nix b/pkgs/by-name/sk/skywalking-eyes/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {

fixed. Please check if it is ok.
