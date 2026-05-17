From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-fido2prf: fix darwin build by patching hardcoded Homebrew paths
Date: Sun, 17 May 2026 08:48:02 +0000
Message-ID: <520963.r4305126122@nixpkgs.nixlore.dev>
In-Reply-To: <520963@nixpkgs.nixlore.dev>
References: <520963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520963#pullrequestreview-4305126122
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- :heavy_check_mark: still builds on Linux:
  ## `nixpkgs-review` result

  Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

  Command: `nixpkgs-review pr 520963`
  Commit: `91aac5dc9169fa98ee934984de14c64bd2d0f59f`

  ---
  ### `x86_64-linux`

    :white_check_mark: 1 package built:

- age-plugin-fido2prf

- :+1: change looks reasonable
- :+1: commit message looks reasonable
- :heavy_check_mark: executable is runnable, :shrug: but doesn't feature `--version` or `--help`, nor do I know how to use it:
  ```
  [nix-shell:~/.cache/nixpkgs-review/pr-520963]$ ./results/age-plugin-fido2prf-x86_64-linux/bin/age-plugin-fido2prf --version
  flag provided but not defined: -version
  Usage of ./results/age-plugin-fido2prf-x86_64-linux/bin/age-plugin-fido2prf:
    -age-plugin string
    	  age-plugin state machine
    -generate string
    	  Generate a new credential for the given relying party ID.
  
  [nix-shell:~/.cache/nixpkgs-review/pr-520963]$ ./results/age-plugin-fido2prf-x86_64-linux/bin/age-plugin-fido2prf --help
  Usage of ./results/age-plugin-fido2prf-x86_64-linux/bin/age-plugin-fido2prf:
    -age-plugin string
    	  age-plugin state machine
    -generate string
    	  Generate a new credential for the given relying party ID.
  
  [nix-shell:~/.cache/nixpkgs-review/pr-520963]$ ./results/age-plugin-fido2prf-x86_64-linux/bin/age-plugin-fido2prf
  unknown state machine ""
  ```

Reviewed-by: das-g <das-g@users.noreply.github.com>
