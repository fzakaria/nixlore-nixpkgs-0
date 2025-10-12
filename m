From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:27:15 +0000
Message-ID: <451168.rc2423404161@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199778@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423404161
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -55,6 +59,7 @@ jobs:
>          with:
>            app-id: ${{ vars.NIXPKGS_CI_APP_ID }}
>            private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
> +          permission-contents: write

Ultimately, the merge-bot itself is a workaround for GitHub missing more fine-grained control over merges - so at some point we will end up with full write permissions, no matter what.
