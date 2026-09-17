From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Thu, 17 Sep 2026 08:19:18 +0000
Message-ID: <562912.rc4034630487@nixpkgs.nixlore.dev>
In-Reply-To: <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4034630487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reminders.ts b/ci/github-script/reminders.ts

non-blocking: @mdaniels5757 has been making some effort towards migrating from plain JavaScript to Typescript. You could consider writing the new script in typescript.

We also run `node --test` now, so you could add tests if there are any units that benefit from testing. [Example](https://github.com/NixOS/nixpkgs/blob/master/ci/github-script/check-target-branch-policy.test.ts). `globToRegExp` may benefit from some behaviour tests unless we drop it.
