From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: limit cutoff to max 1 day
Date: Sun, 20 Jul 2025 19:30:03 +0000
Message-ID: <426946.rc2217929448@nixpkgs.nixlore.dev>
In-Reply-To: <426946.patch.7f9f7a20b043@nixpkgs.nixlore.dev>
References: <426946@nixpkgs.nixlore.dev> <426946.patch.7f9f7a20b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426946#discussion_r2217929448
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -296,7 +296,12 @@ module.exports = async function ({ github, context, core, dry }) {
>        // we are not leaving anyone behind on GHA failures.
>        // Defaults to go back 1 hour on the first run.

Should this comment move into the `Math.max` arguments? Since it relates to the first date argument, and the other date argument has its own comment already.
