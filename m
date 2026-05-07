From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 07 May 2026 13:45:18 +0000
Message-ID: <505103.r4244387572@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#pullrequestreview-4244387572
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on it and sorry for the late review, I was quite busy.

> Should we move the test for pnpm_11 in-tree?

I think yes, your repo is not too big (largest one is the lockfile with ~200 lines). We have the `pnpm-fixup-state-db` in-tree anyway.

I think commit 9def4c167950a8a93caba9286311dcdeb982496f could be split into a refactor and a pnpm 11 specific commit.

Suggestion: we could assert fetcher version 3 when using pnpm 11, but the current deprecation is also going well so this is not that necessary.
