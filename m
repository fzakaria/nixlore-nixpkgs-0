From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Sat, 11 Apr 2026 22:59:41 +0000
Message-ID: <507362.rc3068707488@nixpkgs.nixlore.dev>
In-Reply-To: <507362.patch.a0ee4e7cc019@nixpkgs.nixlore.dev>
References: <507362@nixpkgs.nixlore.dev> <507362.patch.a0ee4e7cc019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507362#discussion_r3068707488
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

This was removed at Profpatsch's request in #505770.

@Profpatsch we try to keep to managing these teams in GitHub, so you actually are still a maintainer in GitHub (removing your name doesn't affect that.) If you want to be removed from the team, please remove yourself in GitHub's UI at https://github.com/orgs/NixOS/teams/bazel/members; but please consider promoting some/all of the existing members to maintainers first so the team is not left without maintainers. Thanks!
