From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add trusted maintainers
Date: Sun, 02 Nov 2025 20:10:22 +0000
Message-ID: <457770.rc2484987881@nixpkgs.nixlore.dev>
In-Reply-To: <457770.rc2484972363@nixpkgs.nixlore.dev>
References: <457770@nixpkgs.nixlore.dev> <457770.rc2484972363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457770#discussion_r2484987881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -143,6 +151,7 @@ async function handleMerge({
>      return members[team_slug]
>    }
>    const committers = await getTeamMembers('nixpkgs-committers')
> +  const trusted_maintainers = await getTeamMembers('nixpkgs-trusted-maintainers')

Right. I intend to put up a proper proposal for this, including all those details on procedures and responsibilities. This PR is just the merge-bot implementation part of that.
