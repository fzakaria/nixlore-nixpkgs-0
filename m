From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix `failed to change directory` error on startup
Date: Sat, 06 Sep 2025 06:49:18 +0000
Message-ID: <439989.c3261398258@nixpkgs.nixlore.dev>
In-Reply-To: <439989@nixpkgs.nixlore.dev>
References: <439989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439989#issuecomment-3261398258
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a [new PR](#440598) that adds `--compile-exec-argv="--"` to the `bun build` command (and includes the update to 0.6.4) instead of this workaround.
