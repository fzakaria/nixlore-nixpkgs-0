From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 16:09:23 +0000
Message-ID: <435294.rc2288641557@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288503175@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288503175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288641557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -9,6 +9,9 @@ on:
>        targetSha:
>          required: true
>          type: string
> +    secrets:

Added a TODO comment that both explains that cachix won't kick it and mentions the idea of caching treefmt's cache somehow.
