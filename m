From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 21:12:51 +0000
Message-ID: <450864.rc2449717136@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449254818@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449254818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449717136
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

Technically the `permission` field is also unnecessary from a code perspective, but from a social perspective it's useful to know who has which access level
