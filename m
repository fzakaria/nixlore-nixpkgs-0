From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 21:42:51 +0000
Message-ID: <470523.rc2616545895@nixpkgs.nixlore.dev>
In-Reply-To: <470523.rc2616531628@nixpkgs.nixlore.dev>
References: <470523@nixpkgs.nixlore.dev> <470523.rc2616531628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523#discussion_r2616545895
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -0,0 +1,92 @@
> [...]
> +  if (failures.size !== 0) {
> +    core.error(
> +      'Please review the guidelines at ' +
> +        'https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions, ' +
> +        'as well as the applicable area-specific guidelines linked there.',
> +    )
> +    core.setFailed(
> +      'Committers: merging is discouraged, but would not break the base branch.',

Now that you mention it, I vaguely recall a discussion around dropping that notice from nixpkgs-vet, for fear that it encourages merging on red CI and muddies the waters around what is a pass or fail.

My preference is not repeating the mistake here, but it's a minor detail and I'm not blocking on it. Feel free to disagree 😁
