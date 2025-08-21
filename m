From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 19:55:34 +0000
Message-ID: <435535.rc2292009018@nixpkgs.nixlore.dev>
In-Reply-To: <435535.rc2291716492@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.rc2291716492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2292009018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -71,8 +71,6 @@ jobs:
>      # to not interrupt main Eval's compare step.
>      continue-on-error: ${{ matrix.version != '' }}
>      name: ${{ matrix.system }}${{ matrix.version && format(' @ {0}', matrix.version) || '' }}
> -    outputs:
> -      targetRunId: ${{ steps.targetRunId.outputs.targetRunId }}

Let me know whether / where we need to adjust any of the comments to make this clearer.
