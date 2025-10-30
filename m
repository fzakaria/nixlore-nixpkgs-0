From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haraka: init at 3.1.1
Date: Thu, 30 Oct 2025 17:45:25 +0000
Message-ID: <457035.rc2478990778@nixpkgs.nixlore.dev>
In-Reply-To: <457035.patch.877acc8cb6e5@nixpkgs.nixlore.dev>
References: <457035@nixpkgs.nixlore.dev> <457035.patch.877acc8cb6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457035#discussion_r2478990778
X-GitHub-Login: acid-bong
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

this commit is much fresher than 3.1.1, consider using `-unstable-` versioning
