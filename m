From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 19:58:23 +0000
Message-ID: <427460.rc2223710779@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2223567653@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2223567653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223710779
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
>            includes = [ "*" ];
>            priority = 1;
>          };
> +
> +        # TODO: Upstream this into treefmt eventually?

I would wait for https://github.com/NixOS/nixpkgs/pull/427529 as it fixes clippy issues.
