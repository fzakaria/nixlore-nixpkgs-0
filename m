From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Wed, 19 Nov 2025 06:40:07 +0000
Message-ID: <462987.rc2540731032@nixpkgs.nixlore.dev>
In-Reply-To: <462987.rc2539739224@nixpkgs.nixlore.dev>
References: <462987@nixpkgs.nixlore.dev> <462987.rc2539739224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462987#discussion_r2540731032
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "0-unstable-2025-02-11";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "jpegli";
> +    rev = "bc19ca2393f79bfe0a4a9518f77e4ad33ce1ab7a";
> +    hash = "sha256-8th+QHLOoAIbSJwFyaBxUXoCXwj7K7rgg/cCK7LgOb0=";
> +    fetchSubmodules = true;

I was checking in the OG package (libjxl) and there it's the same way, there are too many vendored sub-modules that making it work will need a bunch of changes in their cmake.
