From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 14:00:04 +0000
Message-ID: <537051.r4600737442@nixpkgs.nixlore.dev>
In-Reply-To: <537051@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#pullrequestreview-4600737442
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea that packages that depend on problematic packages should themselves be marked with a corresponding problem.

I wonder if it's better to have a dedicated "transitive problem" problem class, so that we don't need slightly contrived "`a` is broken because its dependency `b` is also broken" messages to be manually maintained?
