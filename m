From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/audit-testsuite: init
Date: Thu, 26 Feb 2026 10:46:51 +0000
Message-ID: <465550.rc2858294298@nixpkgs.nixlore.dev>
In-Reply-To: <465550.patch.bff2752ec79e@nixpkgs.nixlore.dev>
References: <465550@nixpkgs.nixlore.dev> <465550.patch.bff2752ec79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465550#discussion_r2858294298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/testsuite.nix b/pkgs/by-name/au/audit/testsuite.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  patches = [
> +    # https://github.com/linux-audit/audit-testsuite/pull/125
> +    (fetchpatch {
> +      url = "https://github.com/tweag/audit-testsuite/commit/bd3f8b612ce3290d86a82170e69ac510818d52e3.patch";
> +      hash = "sha256-rsSQ9uTjTEnDnB1Wlt2/Of2HmS+ajCIX7Iw/FRA4Fng=";
> +    })
> +  ];

In particular this here was necessary
