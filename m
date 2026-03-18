From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Wed, 18 Mar 2026 19:26:49 +0000
Message-ID: <492160.rc2955739160@nixpkgs.nixlore.dev>
In-Reply-To: <492160@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r2955739160
X-GitHub-Login: MattSturgeon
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

A lot of this is already merged. Do you mind rebasing so we can see a clean diff?
