From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 11:01:13 +0000
Message-ID: <450864.rc2451687186@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449254818@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449254818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2451687186
X-GitHub-Login: wolfgangwalther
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

Ah, so that's a change that was manually done to the file, but will be reflected via GitHub modifications later? Got it.

Still: The field is useless in this form, I think.
