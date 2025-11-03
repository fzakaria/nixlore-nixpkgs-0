From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/merge: two minor improvements
Date: Mon, 03 Nov 2025 08:56:00 +0000
Message-ID: <458020.rc2485731178@nixpkgs.nixlore.dev>
In-Reply-To: <458020.patch.5407abeb7d4d@nixpkgs.nixlore.dev>
References: <458020@nixpkgs.nixlore.dev> <458020.patch.5407abeb7d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458020#discussion_r2485731178
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -43,11 +45,11 @@ function runChecklist({
> [...]
>        'Approved by a committer.': committers.intersection(approvals).size > 0,
> -      'Authored by a committer.': committers.has(pull_request.user.id),
>        'Backported via label.':
>          pull_request.user.login === 'nixpkgs-ci[bot]' &&
>          pull_request.head.ref.startsWith('backport-'),
> -      'Created by r-ryantm.': pull_request.user.login === 'r-ryantm',
> +      'Opened by a committer.': committers.has(pull_request.user.id),
> +      'Opened by r-ryantm.': pull_request.user.login === 'r-ryantm',

:+1: thanks
