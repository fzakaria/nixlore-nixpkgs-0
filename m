From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: have eval.full return the report as displayed in CI
Date: Mon, 08 Sep 2025 13:59:22 +0000
Message-ID: <440895.rc2330344231@nixpkgs.nixlore.dev>
In-Reply-To: <440895.rc2330335385@nixpkgs.nixlore.dev>
References: <440895@nixpkgs.nixlore.dev> <440895.rc2330335385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440895#discussion_r2330344231
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -43,3 +43,6 @@ nix-build ci -A eval.full --arg baseline $BASELINE
>  ```
>  
>  Keep in mind to otherwise pass the same set of arguments for both commands (`evalSystems`, `quickTest`, `chunkSize`).
> +Running this command will evaluate the difference between the baseline statistics and the ones at the time of running the command.
> +From that different, it will produce a human-readable report in `$out/step-summary.md`.

I blame Swiss time and my body for the resulting "huh?" moments but perhaps this is just a coping mechanism.
