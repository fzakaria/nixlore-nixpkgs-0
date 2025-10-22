From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: anonymized telemetry opt-in out -> opt-in
Date: Wed, 22 Oct 2025 03:43:00 +0000
Message-ID: <453959.rc2450335379@nixpkgs.nixlore.dev>
In-Reply-To: <453959.rc2450284378@nixpkgs.nixlore.dev>
References: <453959@nixpkgs.nixlore.dev> <453959.rc2450284378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453959#discussion_r2450335379
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -93,6 +93,11 @@ buildPythonPackage rec {
>      # Nixpkgs is taking the version from `chromadb_rust_bindings` which is versioned independently
>      substituteInPlace pyproject.toml \
>        --replace-fail "dynamic = [\"version\"]" "version = \"${version}\""
> +
> +    # Flip anonymized telemetry to opt in versus current opt-in out for privacy

Seems good to me. I hope we can make this unofficial pattern into an official written guideline for packagers.
