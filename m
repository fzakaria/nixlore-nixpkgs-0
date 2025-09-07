From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Add splicing utilities
Date: Sun, 07 Sep 2025 12:27:38 +0000
Message-ID: <426889.rc2328663490@nixpkgs.nixlore.dev>
In-Reply-To: <426889.patch.7ba464154f85@nixpkgs.nixlore.dev>
References: <426889@nixpkgs.nixlore.dev> <426889.patch.7ba464154f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426889#discussion_r2328663490
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -4432,4 +4432,82 @@ runTests {
> [...]
> +    };
> +    expected = {
> +      buildBuild = "buildBuild";
> +      buildHost = "buildHost";
> +      buildTarget = "buildTarget";
> +      hostHost = "hostHost";
> +      hostTarget = "hostTarget";
> +      targetTarget = "targetTarget";

To ensure the test catches logic errors I think we want the expected names and values here to not match each other.
