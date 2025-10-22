From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Wed, 22 Oct 2025 03:22:24 +0000
Message-ID: <453985.rc2450309208@nixpkgs.nixlore.dev>
In-Reply-To: <453985.rc2450270242@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev> <453985.rc2450270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2450309208
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -10,6 +10,14 @@ In order to ensure that the needed packages are generally available without buil
> [...]
>  
> +## GitHub specific code
> +
> +Some of the code is specific to GitHub.
> +This code is currently spread out over multiple places and written in both Bash and JavaScript.
> +The goal is to eventually have all GitHub specific code in `ci/github-script` and written in JavaScript via `actions/github-script`.
> +A lot of code has already been migrated, but some Bash code still remains.
> +New code must not be introduced as Bash, but as JavaScript instead.

We could also say "scripts" instead of "features". "Script" implies some degree of complexity and hints that a dedicated file would usually be used.

(I think most people would _not_ describe any of my [prior examples](https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2450067266) as full-blown "scripts")

I think "features" is fine too; I'm just throwing ideas at the wall.
