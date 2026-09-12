From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sat, 12 Sep 2026 03:36:25 +0000
Message-ID: <561437.rc3994963477@nixpkgs.nixlore.dev>
In-Reply-To: <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r3994963477
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -5,34 +5,70 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "rhysd";
> +    owner = "kjanat";
>      repo = "actionlint";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-mACSb3sYQtkijzk10mPi2ndy3zakonW1jlU7D/DV+SM=";
> +    hash = "sha256-zlBSx7zFUEmTMmCL8J0SSUGN8kQrWPlmq84BzYqsuXw=";
>    };

Even though PR description considers adding the fork as a separate package, the current PR implementation **replaces** the original package with a fork.

cc @NixOS/nixpkgs-ci since actionlint is also used in Nixpkgs CI.
