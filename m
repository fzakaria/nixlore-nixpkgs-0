From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 15:43:05 +0000
Message-ID: <523349.c4525836623@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525836623
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the `util-linux` fix (https://github.com/util-linux/util-linux/commit/77a37084898d6df73783a53135a26b4c8b99bf15), it seems unrelated to the current issue. 

As you can see on my previous comment, I don't use `-c` and still get the `must be superuser to unmount`.
