From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Fri, 17 Oct 2025 13:16:54 +0000
Message-ID: <450864.rc2440003133@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2440003133
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env bash
> +
> +set -euo pipefail
> +
> +ORG=$1
> +REPO=$2
> +
> +# Takes a list of teams as JSON input, returns

The rest of the comment seems to be missing?
