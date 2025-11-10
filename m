From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/teams: restrict to NixOS org
Date: Mon, 10 Nov 2025 20:28:00 +0000
Message-ID: <460458.rc2511877936@nixpkgs.nixlore.dev>
In-Reply-To: <460458.rc2511842396@nixpkgs.nixlore.dev>
References: <460458@nixpkgs.nixlore.dev> <460458.rc2511842396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460458#discussion_r2511877936
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
> @@ -14,6 +14,7 @@ defaults:
>  
>  jobs:
>    sync:
> +    if: github.repository_owner == 'NixOS'

GH helped catch this by sending me an email about a failed workflow run in my fork :)

Regarding the manual trigger: I think this should be added on-demand by forks (which will also have different GH teams).
Note that the periodic merge actions don't allow the manual trigger, either.
