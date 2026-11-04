From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Wed, 04 Nov 2026 23:57:09 +0000
Message-ID: <583373.rc4474882777@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4474882777
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -180,6 +180,23 @@ with lib.maintainers;
> [...]
>  
>    cuda = {
> +    # FIXME: GitHub Team is currently (late 2026) controlled by SC+Board,
> +    # so even though `@NixOS/cuda-maintainers` historically referred to `teams.cuda`,
> +    # it now effectively points at `teams.cuda-ng`, and the CI is currently incapable
> +    # of handling name collisions so we omit `teams.cuda.github`.
> +
> +    # github = "cuda-maintainers";

Doesn't resolve the issue of invalidated GitHub tags in the old PRs and issues, but otherwise is factual
