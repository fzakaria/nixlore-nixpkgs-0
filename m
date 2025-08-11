From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Mon, 11 Aug 2025 16:10:44 +0000
Message-ID: <427724.rc2267287861@nixpkgs.nixlore.dev>
In-Reply-To: <427724.rc2266974043@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.rc2266974043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2267287861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -22,13 +26,49 @@ defaults:
>      shell: bash
>  
>  jobs:
> +  versions:
> +    if: inputs.testVersions

It at least works with the default value - because the push event does not trigger the `versions` job. I'll double check to confirm that this is also the case when the `pr.yaml` workflow sends an explicit false.
