From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: have eval.full return the report as displayed in CI
Date: Mon, 08 Sep 2025 13:56:18 +0000
Message-ID: <440895.rc2330335385@nixpkgs.nixlore.dev>
In-Reply-To: <440895.patch.07916fc3fd84@nixpkgs.nixlore.dev>
References: <440895@nixpkgs.nixlore.dev> <440895.patch.07916fc3fd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440895#discussion_r2330335385
X-GitHub-Login: wolfgangwalther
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

different is not a noun, is it?

```suggestion
From that difference, it will produce a human-readable report in `$out/step-summary.md`.
```
