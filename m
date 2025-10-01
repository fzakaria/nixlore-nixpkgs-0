From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: 19872 -> 19884
Date: Wed, 01 Oct 2025 13:43:52 +0000
Message-ID: <447657.c3356406305@nixpkgs.nixlore.dev>
In-Reply-To: <447657@nixpkgs.nixlore.dev>
References: <447657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447657#issuecomment-3356406305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case the libre kernel does not get removed, from now on, should the commit message be:
linux_{latest,6_12}-libre: oldVersion -> newVersion
so that ofborg builds both the latest and the stable, or should it be kept like now, with `ofborg test`?
