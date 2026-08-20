From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Thu, 20 Aug 2026 21:49:08 +0000
Message-ID: <553786.rc3825624223@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3813960473@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3813960473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3825624223
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -85,7 +85,7 @@ jobs:
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
>            (contains(fromJSON(inputs.baseBranch).type, 'primary')
> -            || startsWith(fromJSON(inputs.baseBranch).branch, 'staging-nixos')
> +            || contains(fromJSON(inputs.baseBranch).type, 'staging-nixos')

Yes it's no longer necessary with the new code structure.
