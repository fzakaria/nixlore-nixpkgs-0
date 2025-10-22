From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 10:41:38 +0000
Message-ID: <450864.rc2451583474@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449254818@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449254818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2451583474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,83 @@
> [...]
> +          )
> +          result[team.slug] = {
> +            description: team.description,
> +            id: team.id,
> +            maintainers,
> +            members,
> +            name: team.name,
> +            parent: team.parent != null ? team.parent.slug : null,

Marketing team is like that because I manually added it in https://github.com/NixOS/nixpkgs/commit/c3395b32d34d5ea064a6e6fb4119e474541fba82, see the remaining TODO in the PR description
