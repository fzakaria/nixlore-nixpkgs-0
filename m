From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: 0.20.2 -> 0.22.0
Date: Mon, 26 Jan 2026 01:56:31 +0000
Message-ID: <482536.rc2726150548@nixpkgs.nixlore.dev>
In-Reply-To: <482536.patch.e54e8ea1501c@nixpkgs.nixlore.dev>
References: <482536@nixpkgs.nixlore.dev> <482536.patch.e54e8ea1501c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482536#discussion_r2726150548
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oama/generated-package.nix b/pkgs/by-name/oa/oama/generated-package.nix
> @@ -34,11 +35,11 @@
> [...]
> +  version = "0.22.0";
>    src = fetchgit {
>      url = "https://github.com/pdobsan/oama.git";
> -    sha256 = "1zr2a77b3azdqyk6hzchhg573gwwb5h0d7x382srggm25lp3isk9";
> -    rev = "bbe5a6d9f87659c8a24b6515694acf1b522a396b";
> +    sha256 = "1lasr8psfsgc43in6lgaf7byvmdvanhg7idxijz504z6ga7v0pnj";
> +    rev = "e419ef10ca4feacf4818c5cd9bd5e617f7ee2ee7";
>      fetchSubmodules = true;

`fetchSubmodules` is not needed.  We can pass `--dont-fetch-submodules` to `cabal2nix` in the update script to disable it.
