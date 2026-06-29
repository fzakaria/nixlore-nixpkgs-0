From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Mon, 29 Jun 2026 15:17:21 +0000
Message-ID: <536699.rc3492764084@nixpkgs.nixlore.dev>
In-Reply-To: <536699.patch.25f9933883dc@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev> <536699.patch.25f9933883dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#discussion_r3492764084
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -60,18 +60,9 @@ buildGoModule (finalAttrs: {
> [...]
> -        "TestGetDocLinkForPulumiType"
> -
>          # Seems to require TTY.
>          "TestProgressEvents"
>  
> -        # Flaky; upstream “fixed” it by increasing timeout.
> -        # https://github.com/pulumi/pulumi/pull/20116
> -        "TestAnalyzerCancellation"

I wasn't sure if the comment means that this skip can be removed when the mentioned PR is merged. The tests ran fine the few times I ran them locally, but I'll add this skip back if it turns out to fail on CI.
