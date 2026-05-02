From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetx: 2.11.3 -> 2.11.5
Date: Sat, 02 May 2026 09:50:42 +0000
Message-ID: <500343.c4363534444@nixpkgs.nixlore.dev>
In-Reply-To: <500343@nixpkgs.nixlore.dev>
References: <500343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500343#issuecomment-4363534444
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ill look into da build problem today.

> Can you avoid reordeing the targets list also? Or as a separate commit maybe so that the diff is more readable for adding new targets.

Yep, I think this is the last time we need to reorder. I thought reordering it to match the upstream array might make it easier to check diffs with upstream-supported devices in the future.
