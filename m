From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:35:28 +0000
Message-ID: <450864.rc2449163121@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449163121
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team-sync.yml b/.github/workflows/team-sync.yml
> @@ -0,0 +1,77 @@
> [...]
> +  # Allows manual trigger
> +  workflow_dispatch:
> +
> +permissions: {}
> +
> +jobs:
> +  sync:
> +    name: sync

nit:

`name: sync` can be removed, because it's the same as the attr name.


```suggestion
```
