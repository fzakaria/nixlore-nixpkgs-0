From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Mon, 16 Feb 2026 21:19:56 +0000
Message-ID: <491086.rc2814072835@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2813727612@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2813727612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2814072835
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/package.nix b/pkgs/by-name/pa/pana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "pana";
> +    rev = version;
> +    hash = "sha256-SMYt7UJtIdkdxAKaZlfJvFo8/MvZVI1EN/cpdOqm82E=";
> +  };
> +
> +  sourceRoot = src.name;

Good catch! That is true, the source of the package is the repository root so this is indeed not needed hence I applied the change. Thank you for the review!
