From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.0.0 -> 31.6.0
Date: Thu, 10 Sep 2026 15:23:28 +0000
Message-ID: <553500.c5621100254@nixpkgs.nixlore.dev>
In-Reply-To: <553500@nixpkgs.nixlore.dev>
References: <553500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553500#issuecomment-5621100254
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 31.6.0 is available

I’ve been aware of this a little bit, however have been sitting on it. I wanted to test this on the T1 platforms (`aarch64-linux`, `aarch64-darwin`, `x86_64-linux`), since I have all of them. I’ve done basic tests for `x86_64-linux` (it compiles, creates at least one video fine). Please help test this PR on the other platforms and/or more throughly (other use cases), since upstream have removed the automated tests.

As for those more knowledgeable about Nixpkgs, is acceptable to not update a PR? I ask, because if keeping my PR on an older version helps get it merged, I’d rather do that and get r-ryantm to update. `21.6.0` is not one of those, since the nim dependencies changed from 21.5.0 -> 21.6.0. I don’t think the bot would successfully update it.
