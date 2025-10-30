From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haraka: init at 3.1.1
Date: Thu, 30 Oct 2025 18:38:16 +0000
Message-ID: <457035.rc2479151381@nixpkgs.nixlore.dev>
In-Reply-To: <457035.rc2478990778@nixpkgs.nixlore.dev>
References: <457035@nixpkgs.nixlore.dev> <457035.rc2478990778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457035#discussion_r2479151381
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haraka/package.nix b/pkgs/by-name/ha/haraka/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +
> +buildNpmPackage {
> +  pname = "haraka";
> +  version = "3.1.1";

thanks! i followed your advice here now.
i originally considered using `3.1.1`, but then found that lacked the lock file, while this seemed the first commit adding it that had their CI go green.
