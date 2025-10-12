From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sun, 12 Oct 2025 11:59:41 +0000
Message-ID: <451312.rc2423751740@nixpkgs.nixlore.dev>
In-Reply-To: <451312.patch.00e7b934fb10@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev> <451312.patch.00e7b934fb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#discussion_r2423751740
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -148,20 +151,19 @@ module.exports = async ({ github, context, core, dry }) => {
>        ).labels
>  
>        Object.assign(prLabels, evalLabels, {
> +        '4.workflow: merge-bot eligible': await handleMerge({

I guess the most discussion on this PR is to be about:
- Do we want a label here?
- Is `4.workflow` the right category / is the label name OK?
