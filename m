From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Tue, 18 Nov 2025 21:53:08 +0000
Message-ID: <462987.rc2539739224@nixpkgs.nixlore.dev>
In-Reply-To: <462987.patch.bd03a82749ff@nixpkgs.nixlore.dev>
References: <462987@nixpkgs.nixlore.dev> <462987.patch.bd03a82749ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462987#discussion_r2539739224
X-GitHub-Login: dotlambda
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

It would be great to unvendor everything in the `third_party` directory.
