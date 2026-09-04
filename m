From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Fri, 04 Sep 2026 14:57:19 +0000
Message-ID: <558549.rc3935223355@nixpkgs.nixlore.dev>
In-Reply-To: <558549.patch.4b0e0f5adccf@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev> <558549.patch.4b0e0f5adccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#discussion_r3935223355
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -4,7 +4,7 @@
>    bun,
>    darwin,
>    fetchFromGitHub,
> -  makeBinaryWrapper,
> +  makeWrapper,

Maybe add a comment for the workaround, and that this should be removed/changed back in the future.
