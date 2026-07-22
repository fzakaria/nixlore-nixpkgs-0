From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [Backport release-26.05] telegram-desktop (and forks): 6.8.1 -> 7.1.5
Date: Wed, 22 Jul 2026 05:41:12 +0000
Message-ID: <543925.c5042273832@nixpkgs.nixlore.dev>
In-Reply-To: <543925@nixpkgs.nixlore.dev>
References: <543925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543925#issuecomment-5042273832
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like libdispatch is still used by these:

Yeah and you see it fails to build what makes it fall back to QThreadPool either way, with or without clang, just consuming more build time with it.
