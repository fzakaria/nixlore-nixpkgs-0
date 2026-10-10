From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Sat, 10 Oct 2026 12:25:47 +0000
Message-ID: <550875.rc4237603376@nixpkgs.nixlore.dev>
In-Reply-To: <550875.patch.5f7e59dca1c9@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.patch.5f7e59dca1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r4237603376
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -381,7 +381,7 @@ Available options:
>  
>  - `pnpmBuildScript`: select which script from `package.json` to run. Defaults to `build`.
>  - `pnpmBuildFlags`: array of flags to pass to the build script.
> -- `pnpmFlags`: currently the same as `pnpmBuildFlags`, but might be used by other hooks in the future.
> +- `pnpmFlags`: array of flags passed to all invocations of pnpm itself.

👍 

I also didn't catch this in the PR that introduced it. It is arguably bad to say things like "currently" and then point to other places. Plain description of mechanisms is much appreciated.
