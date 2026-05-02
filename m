From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.11] buildPython*: support fixed-point arguments
Date: Sat, 02 May 2026 01:41:07 +0000
Message-ID: <476950.c4362562995@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950#issuecomment-4362562995
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether we should include https://github.com/NixOS/nixpkgs/pull/489751 in the backport or not? Doing so resolves the [merge conflict](https://github.com/NixOS/nixpkgs/pull/476950#pullrequestreview-4214049909) in the reformat commit, but it means we may need to target `staging-25.11`.

EDIT: It's not backported for python3, so let's be consistent and consider it a separate matter.
