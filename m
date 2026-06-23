From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 18:35:40 +0000
Message-ID: <534652.rc3462066437@nixpkgs.nixlore.dev>
In-Reply-To: <534652.rc3461590805@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.rc3461590805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3462066437
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> [...]
> +  if (!nudge) {
> +    const body = [
> +      NUDGE_MARKER,
> +      `@${item.user?.login} This pull request is marked as stale and has had a merge conflict with its target branch for over two months.`,
> +      '',
> +      'To get it moving again:',
> +      '',
> +      '- Rebase it against the target branch and resolve the merge conflict.',

Implemented
