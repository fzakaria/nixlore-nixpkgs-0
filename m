From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: advertise that merge bot can be used on eligible backports
Date: Sun, 07 Dec 2025 17:51:42 +0000
Message-ID: <468727.rc2596477354@nixpkgs.nixlore.dev>
In-Reply-To: <468727.rc2596468087@nixpkgs.nixlore.dev>
References: <468727@nixpkgs.nixlore.dev> <468727.rc2596468087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468727#discussion_r2596477354
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -61,6 +61,9 @@ jobs:
>  
>              Even as a non-committer, if you find that it is not acceptable, leave a comment.
>  
> +            > [!TIP]
> +            > If you maintain all packages touched in this pull request, and they are all located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this update using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixpkgs-merge-bot).

Forgot to edit that bit! Fixed, and I also changed "touched in" to "touched by".
