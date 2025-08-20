From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script/prepare: init from actions/get-merge-commit
Date: Wed, 20 Aug 2025 13:07:49 +0000
Message-ID: <434541.rc2288115590@nixpkgs.nixlore.dev>
In-Reply-To: <434541.rc2287982452@nixpkgs.nixlore.dev>
References: <434541@nixpkgs.nixlore.dev> <434541.rc2287982452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434541#discussion_r2288115590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -24,7 +24,7 @@ module.exports = async function ({ github, context, core, dry }) {
>  
>      async function extract({ sha, commit }) {
>        const noCherryPick = Array.from(
> -        commit.message.matchAll(/^Not-cherry-picked-because: (.*)$/g)
> +        commit.message.matchAll(/^Not-cherry-picked-because: (.*)$/g),

Went with the faster `biome` instead of prettier, adding it in #435259.
