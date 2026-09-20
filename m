From: "kjanat" <kjanat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 19:49:02 +0000
Message-ID: <561437.rc4057906790@nixpkgs.nixlore.dev>
In-Reply-To: <561437.rc3994963477@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.rc3994963477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4057906790
X-GitHub-Login: kjanat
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

@jian-lin Trust is a fair concern. I don't think Nixpkgs should *merely* trust fork because it's more recent mainance. Also I do appreciate the age of the fork being a factor.

For context, I've been trying to make that trust auditable: releases are immutable and automated, release artifacts carry SHA-256 digests, SBOMs and GitHub artifact attestations. Of course, that doesn't replace reviewing the actual code.

I'm obviously somewhat biased here :stuck_out_tongue_winking_eye:, but I'd be very happy to see the Nix community adopt the fork _if_ it can earn that trust.
