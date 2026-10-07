From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 2.0.0
Date: Wed, 07 Oct 2026 14:45:30 +0000
Message-ID: <552802.rc4208339632@nixpkgs.nixlore.dev>
In-Reply-To: <552802@nixpkgs.nixlore.dev>
References: <552802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552802#discussion_r4208339632
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -215,40 +112,18 @@
>  
>  - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
>  
> -- `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
> +- `comodoro` has been updated from 0.1.2 to 2.0.0, which brings the breaking changes of both major releases; see the [upstream changelog](https://github.com/pimalaya/comodoro/blob/v2.0.0/CHANGELOG.md).

the release notes target nixpkgs-specific issues. There is no nixpkgs service for this program, and nothing actionable on the nix side. Mentioning every program bump doesn't scale, I beleive you should remove it.
