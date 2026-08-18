From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 21:55:33 +0000
Message-ID: <554075.rc3808215939@nixpkgs.nixlore.dev>
In-Reply-To: <554075.rc3808183126@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.rc3808183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808215939
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,31 @@ jobs:
> [...]
> +          persist-credentials: false
> +          sparse-checkout: .github/actions
> +
> +      - name: Checkout merge and target commits
> +        uses: ./.github/actions/checkout
> +        with:
> +          merged-as-untrusted-at: ${{ inputs.mergedSha }}
> +          target-as-trusted-at: ${{ inputs.targetSha }}

Jinx! fa85be3683e1154011f3c7306760e486fbd5df25 (will squash if it works)
