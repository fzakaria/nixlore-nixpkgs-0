From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 18:13:31 +0000
Message-ID: <435547.rc2291804598@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2291804598
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> [...]
> +    name: Push
> +    needs: [prepare]
> +    uses: ./.github/workflows/push.yml
> +    # Those are not actually used on push, but will throw an error if not set.
> +    permissions:
> +      statuses: write
> +    secrets:
> +      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}

Same
