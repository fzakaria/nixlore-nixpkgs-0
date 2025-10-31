From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:09:13 +0000
Message-ID: <457243.rc2482913326@nixpkgs.nixlore.dev>
In-Reply-To: <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482913326
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -39,10 +39,6 @@ jobs:
>    update:
>      runs-on: ubuntu-24.04-arm
>      if: github.event_name != 'schedule' || github.repository_owner == 'NixOS'
> -    env:
> -      # TODO: Remove after 2026-03-04, when Node 24 becomes the default.
> -      # https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/
> -      FORCE_JAVASCRIPT_ACTIONS_TO_NODE24: "true"

Q: how come we can drop this? We stopped using some node24 feature in this PR?
