From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Mon, 19 Jan 2026 18:47:37 +0000
Message-ID: <481205.rc2705797802@nixpkgs.nixlore.dev>
In-Reply-To: <481205.patch.a4d5f8a6b11e@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev> <481205.patch.a4d5f8a6b11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205#discussion_r2705797802
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
> @@ -0,0 +1,135 @@
> +/// @ts-check
> +
> +// TODO: should this be combined with the branch checks in prepare.js?
> +// They do seem quite similar, but this needs to run after eval,
> +// and prepare.js obviously doesn't.

What's your sense of the tradeoffs?
