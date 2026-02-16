From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Mon, 16 Feb 2026 21:37:00 +0000
Message-ID: <491086.rc2814112006@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2813727895@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2813727895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2814112006
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/package.nix b/pkgs/by-name/pa/pana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "pana";
> +  version = "0.23.9";
> +
> +  # Fetch the whole monorepo
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "pana";
> +    rev = version;

Thank you for the review! Done.
