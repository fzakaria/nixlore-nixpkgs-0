From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sun, 30 Aug 2026 09:22:53 +0000
Message-ID: <556271.rc3888981032@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc3887236270@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc3887236270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3888981032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3837,6 +3837,9 @@
>    "javascript-pnpm": [
>      "index.html#javascript-pnpm"
>    ],
> +  "javascript-pnpm-pnpmConfigHook": [
> +    "index.html#javascript-pnpm-pnpmConfigHook"

> [@doronbehar](https://github.com/doronbehar) On the separate commit: OK to keep history append-only during review so the path stays visible then split it out in the pre-merge cleanup?

No, please always restructure the PR as the set of commits in the correct order. That's part of what we can approve. Changes should make sense only in their final desired order. See also https://github.com/NixOS/nixpkgs/pull/400934
