From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/test-driver: make maintainer-team github-based and add owners, rename from 'tests'
Date: Thu, 25 Jun 2026 13:13:08 +0000
Message-ID: <535269.rc3474634914@nixpkgs.nixlore.dev>
In-Reply-To: <535269.patch.a742480e9f9d@nixpkgs.nixlore.dev>
References: <535269@nixpkgs.nixlore.dev> <535269.patch.a742480e9f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535269#discussion_r3474634914
X-GitHub-Login: tfc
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

Nitpick but easy to fix:

```suggestion
    scope = "Maintain the NixOS integration test driver.";
```
