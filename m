From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 05 Aug 2026 17:20:21 +0000
Message-ID: <546792.rc3722612834@nixpkgs.nixlore.dev>
In-Reply-To: <546792.rc3719914874@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev> <546792.rc3719914874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#discussion_r3722612834
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  symlinkJoin,
> +  makeWrapper,
> +  npb-unwrapped,
> +
> +  git,
> +  net-tools,
> +  nix,
> +  nix-eval-jobs,

Yes I was very excited when I saw the release notes! :smiley:

Also it looks like my nix-eval-jobs PR got merged already, we should be able to just rebase onto the latest `master` and then get Nix 2.35 by replacing `nix` with `nix-eval-jobs.nix` I think?
