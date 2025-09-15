From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: don't add stale if issue was mentioned
Date: Mon, 15 Sep 2025 08:00:31 +0000
Message-ID: <443016.rc2348172012@nixpkgs.nixlore.dev>
In-Reply-To: <443016.rc2348089515@nixpkgs.nixlore.dev>
References: <443016@nixpkgs.nixlore.dev> <443016.rc2348089515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443016#discussion_r2348172012
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -263,6 +263,8 @@ module.exports = async ({ github, context, core, dry }) => {
>                'assigned',
>                'commented', // uses updated_at, because that could be > created_at
>                'committed', // uses committer.date
> +              'connected',
> +              'cross-referenced',

Yeah, that would be the better way of going about it, changed.
