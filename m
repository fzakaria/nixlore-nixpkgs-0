From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 23:23:04 +0000
Message-ID: <537051.r4604651262@nixpkgs.nixlore.dev>
In-Reply-To: <537051@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#pullrequestreview-4604651262
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just based off the diff, discussion, and description, this SGTM. Thanks!

I've tried not to give too much "wording suggestion"-style feedback, but I did comment on a couple minor spots that tripped me up a little. (Nothing blocking)

I still think we should consider _how_ depending-on-a-problem should be represented in `meta` and how it should be displayed to end-users:

> I wonder if it's better to have a dedicated "transitive problem" problem class, so that we don't need slightly contrived "`a` is broken because its dependency `b` is also broken" messages to be manually maintained?

but that doesn't block the core impl or core concept.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
