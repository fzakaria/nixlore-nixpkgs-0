From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Sat, 28 Mar 2026 17:47:55 +0000
Message-ID: <492160.rc3005102623@nixpkgs.nixlore.dev>
In-Reply-To: <492160.rc2955739160@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.rc2955739160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r3005102623
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -29,7 +29,7 @@ jobs:
>          with:
>            persist-credentials: false
>            sparse-checkout: |
> -            ci/supportedSystems.json
> +            ci/github-script/supportedSystems.js

Done. It does still include https://github.com/NixOS/nixpkgs/pull/492186, which is required for https://github.com/NixOS/nixpkgs/pull/492189 to not break eval, but should be possible to review/merge now.
