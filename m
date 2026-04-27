From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Mon, 27 Apr 2026 21:10:49 +0000
Message-ID: <507362.rc3150212174@nixpkgs.nixlore.dev>
In-Reply-To: <507362.rc3068707488@nixpkgs.nixlore.dev>
References: <507362@nixpkgs.nixlore.dev> <507362.rc3068707488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507362#discussion_r3150212174
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -41,6 +41,7 @@
>      "description": "Maintenance of https://bazel.build/ and related packages",
>      "id": 5468470,
>      "maintainers": {
> +      "Profpatsch": 3153638

@NixOS/org could you please remove @Profpatsch as maintainer of [the bazel team](https://github.com/orgs/NixOS/teams/bazel/members) per their request in #505770? You may want to promote some or all of the current members to maintainers so you don't need to keep doing this. (I don't know how much trust is required for maintainership of the team, but I note that kalbasit is already a nixpkgs committer.)
