From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: modernize
Date: Thu, 05 Feb 2026 16:55:41 +0000
Message-ID: <486075.rc2770179333@nixpkgs.nixlore.dev>
In-Reply-To: <486075.rc2764325382@nixpkgs.nixlore.dev>
References: <486075@nixpkgs.nixlore.dev> <486075.rc2764325382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486075#discussion_r2770179333
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mockgen/package.nix b/pkgs/by-name/mo/mockgen/package.nix
> @@ -24,27 +23,19 @@ buildGoModule rec {
> [...]
> -    command = "mockgen -version";
> -    version = ''
> -      v${version}
> -      Commit: unknown
> -      Date: 1970-01-01T00:00:00Z
> -    '';
> -  };
> +  passthru.tests.version = versionCheckHook;

Ah. Thanks for the correction! Should be fixed in 6933fe0d27ab2a7e49c52bc635ed616c3f8803ea.
