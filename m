From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: document nixpkgs-merge-bot
Date: Sat, 01 Nov 2025 23:18:06 +0000
Message-ID: <457657.rc2483991859@nixpkgs.nixlore.dev>
In-Reply-To: <457657.rc2483986400@nixpkgs.nixlore.dev>
References: <457657@nixpkgs.nixlore.dev> <457657.rc2483986400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457657#discussion_r2483991859
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -18,6 +18,40 @@ The goal is to eventually have all GitHub specific code in `ci/github-script` an
>  A lot of code has already been migrated, but some Bash code still remains.
>  New CI features need to be introduced in JavaScript, not Bash.
>  
> +## Nixpkgs merge bot
> +
> +The Nixpkgs merge bot empowers package maintainers by enabling them to merge PRs related to their own packages.
> +It serves as a bridge for maintainers to quickly respond to user feedback, facilitating a more self-reliant approach.
> +Especially when considering the scale of [3’976 maintainers][maintainers] compared to just [235 committers][committers], this bot is a game-changer.

Went with:
> Especially when considering there are roughly 20 maintainers for every committer, this bot is a game-changer.
