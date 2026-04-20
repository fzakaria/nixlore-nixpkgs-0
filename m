From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse.nix: Fail on warning
Date: Mon, 20 Apr 2026 19:28:29 +0000
Message-ID: <511836.r4142771184@nixpkgs.nixlore.dev>
In-Reply-To: <511836@nixpkgs.nixlore.dev>
References: <511836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511836#pullrequestreview-4142771184
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All warnings [lix] emits are deprecation warnings which we would like to turn into hard errors in the future, but are still too widespread in use, including in Nixpkgs

What's the status of these warnings in Nixpkgs now? We can't merge CI that's already failing. If this is blocked by treewide cleanup, then it should be a draft and (ideally) reference blocking issues/PRs.
