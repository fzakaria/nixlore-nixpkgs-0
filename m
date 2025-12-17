From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Wed, 17 Dec 2025 19:32:57 +0000
Message-ID: <468244.rc2628384718@nixpkgs.nixlore.dev>
In-Reply-To: <468244.rc2596651598@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.rc2596651598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2628384718
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -33,6 +33,8 @@
>  
>  - Added `dell-bios-fan-control` package and service.
>  
> +- `forgejo-runner` now requires Git. Consider adding it to the services search path via `systemd.services.gitea-runner-${instance}.path = [ pkgs.git ]`.

Our discussion yielded that a wrapper would be a short-term hotfix.
