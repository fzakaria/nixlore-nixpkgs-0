From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 09:31:37 +0000
Message-ID: <431688.rc2259705361@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259648365@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259648365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259705361
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -529,6 +529,37 @@ Package upgrades with more extensive changes require more verbose commit message
>  Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
>  Many pull requests don't make sense as a single commit anyway.
>  
> +#### Git Commit Prefixes & Automatic CI Builds

> I'm not a fan of "single headline on a level". Aka this is the only `####` headline below `### Writing good commit messages`. Is this the right structure?

Me too, and since I'm moving to `pkgs/README.md#commit-convensions` this is not needed.
