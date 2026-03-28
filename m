From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Sat, 28 Mar 2026 17:44:28 +0000
Message-ID: <492160.rc3005098654@nixpkgs.nixlore.dev>
In-Reply-To: <492160.rc2955703159@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.rc2955703159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r3005098654
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -80,7 +77,7 @@ jobs:
>  
>        - name: Build shell
>          if: contains(matrix.builds, 'shell')
> -        run: echo "${{ matrix.systems }}" | xargs -n1 nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system
> +        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system '${{ matrix.system }}'

Makes sense! Done.
