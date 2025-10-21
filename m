From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 17:35:05 +0000
Message-ID: <450864.rc2449162123@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449162123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team-sync.yml b/.github/workflows/team-sync.yml
> @@ -0,0 +1,77 @@
> [...]
> +  workflow_dispatch:
> +
> +permissions: {}
> +
> +jobs:
> +  sync:
> +    name: sync
> +    runs-on: ubuntu-latest

We have pinned specific versions of the runner image everywhere. Also, we use `-arm` by default, because that is more efficient. So let's use `ubuntu-24.04-arm` like in most places.


```suggestion
    runs-on: ubuntu-24.04-arm
```
