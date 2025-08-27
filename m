From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.86.4 -> 1.86.5
Date: Wed, 27 Aug 2025 14:49:00 +0000
Message-ID: <437536.c3228522523@nixpkgs.nixlore.dev>
In-Reply-To: <437536@nixpkgs.nixlore.dev>
References: <437536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3228522523
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure is a red herring, or maybe a dead canary. It reproduces on `master` with the current tailscale. Seems like this is a kernel regression.

- https://lkml.org/lkml/2025/8/22/1885
- https://lore.kernel.org/all/20250821105806.1453833-1-wangzijie1@honor.com/T/#u
