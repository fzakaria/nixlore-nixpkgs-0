From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Wed, 22 Oct 2025 10:58:12 +0000
Message-ID: <453985.rc2451668365@nixpkgs.nixlore.dev>
In-Reply-To: <453985.rc2450270242@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev> <453985.rc2450270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2451668365
X-GitHub-Login: wolfgangwalther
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

I think "features" catches cases of "significantly expanding the scope of an existing bash script with more features" vs "fixing a small bug in an existing bash script" better, where the former should be preceded by a migration of JavaScript, while the latter should be considered OK?
