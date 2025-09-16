From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_1: 1.2.0 -> 1.3.0, garage_2: 2.0.0 -> 2.1.0, garage_0_9: remove
Date: Tue, 16 Sep 2025 13:29:36 +0000
Message-ID: <443428.rc2352524472@nixpkgs.nixlore.dev>
In-Reply-To: <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev> <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428#discussion_r2352524472
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -54,44 +47,23 @@ let
> [...]
>          "sqlite"
> +        "syslog"
> +        "telemetry-otlp"
>        ];
>  
> -      disabledTests = [
> -        # Upstream told us this test is flakey.
> -        "k2v::poll::test_poll_item"

Upstream has this test disabled now.
