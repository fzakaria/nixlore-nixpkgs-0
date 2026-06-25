From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/test-driver: make maintainer-team github-based and add owners, rename from 'tests'
Date: Thu, 25 Jun 2026 15:26:37 +0000
Message-ID: <535269.rc3475582493@nixpkgs.nixlore.dev>
In-Reply-To: <535269.rc3474634914@nixpkgs.nixlore.dev>
References: <535269@nixpkgs.nixlore.dev> <535269.rc3474634914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535269#discussion_r3475582493
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -747,8 +748,8 @@ with lib.maintainers;
>      enableFeatureFreezePing = true;
>    };
>  
> -  tests = {
> -    members = [ tfc ];
> +  test-driver = {
> +    github = "test-driver";
>      scope = "Maintain the NixOS VM test runner.";

Seems like you're not supposed to do this in this file anyways. I put your stuff into the GH team's description though.
