From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: wrap with kubectl in PATH
Date: Sun, 26 Jul 2026 20:07:43 +0000
Message-ID: <543780.rc3653328823@nixpkgs.nixlore.dev>
In-Reply-To: <543780.rc3632400695@nixpkgs.nixlore.dev>
References: <543780@nixpkgs.nixlore.dev> <543780.rc3632400695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543780#discussion_r3653328823
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
> @@ -4,9 +4,11 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  makeWrapper,
>    testers,
>    nix-update-script,
>    k9s,
> +  kubectl,

I'll go with `--suffix`.
