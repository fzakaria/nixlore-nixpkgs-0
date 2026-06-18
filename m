From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: fix passthru
Date: Thu, 18 Jun 2026 13:04:56 +0000
Message-ID: <532870.r4525047135@nixpkgs.nixlore.dev>
In-Reply-To: <532870@nixpkgs.nixlore.dev>
References: <532870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532870#pullrequestreview-4525047135
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. This gives me ideas for further cleanup, such as re-thinking `tests.simple` in terms of `treefmtWithConfig.check` or even re-using on the existing `treefmt.tests` which already cover the same issues.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
