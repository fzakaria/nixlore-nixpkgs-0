From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Mon, 16 Feb 2026 21:18:08 +0000
Message-ID: <491088.rc2814068497@nixpkgs.nixlore.dev>
In-Reply-To: <491088.rc2813721708@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.rc2813721708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2814068497
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "webdev";
> +  version = "3.8.0";
> +
> +  # Fetch the whole monorepo
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "webdev";
> +    rev = "webdev-v${version}";

Hello! Thank you for the review and linking the docs. I've applied the change across all PRs.
