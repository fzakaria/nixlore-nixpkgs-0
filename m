From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 12:06:27 +0000
Message-ID: <431146.rc2254147872@nixpkgs.nixlore.dev>
In-Reply-To: <431146.patch.04c039f99317@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.patch.04c039f99317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254147872
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -0,0 +1,32 @@
> +name: Merge Group

Should we have a comment explaining that this is a top-level workflow analogous to `pr.yml` and `push.yml`? And that this one and `pr.yml` implement a "required" status check job? Or perhaps we should call out these top-level workflows in the CI README?

While we have _"This would prevent all PRs from passing the merge queue"_ below, and we have explicit usage of the `merge_group` event, but I wonder if we can be more explicit about this workflows intended purpose and how it relates to blocking groups of queued PRs?
