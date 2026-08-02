From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 21:36:10 +0000
Message-ID: <545903.rc3700353279@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685831489@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685831489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3700353279
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,131 +913,127 @@ stdenv.mkDerivation {
> [...]
>  ### How are update scripts executed?
>  
> -Update scripts are to be invoked by the [automatic package update script](../maintainers/scripts/update.nix).
> +Update scripts can be invoked by:
> +
> +- The [automatic package update script](../maintainers/scripts/update.nix).
> +- `nixpkgs-update` iterating Nixpkgs continuously.
> +- [`nix-update`](https://github.com/Mic92/nix-update) when used with the `--use-update-script` flag.

I still do not see why we should mention `nixpkgs-update` and `nix-update` here because none of 4 points in my first comment is addressed. (Yes, I have seen your updated diff.)

I suggest we postpone the not-very-related addition to a future PR to not slow down the merge of this PR.
